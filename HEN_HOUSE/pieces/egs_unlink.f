
C##############################################################################
C
C  EGSnrc unlink function for compilers without one
C  Copyright (C) 2026 National Research Council Canada
C
C  This file is part of EGSnrc.
C
C  EGSnrc is free software: you can redistribute it and/or modify it under
C  the terms of the GNU Affero General Public License as published by the
C  Free Software Foundation, either version 3 of the License, or (at your
C  option) any later version.
C
C  EGSnrc is distributed in the hope that it will be useful, but WITHOUT ANY
C  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
C  FOR A PARTICULAR PURPOSE.  See the GNU Affero General Public License for
C  more details.
C
C  You should have received a copy of the GNU Affero General Public License
C  along with EGSnrc. If not, see <http://www.gnu.org/licenses/>.
C
C##############################################################################


C*****************************************************************************
C
C Delete the file fname and return 0, or return -1 if it could not be
C deleted. fname may be terminated by char(0).
C
C As your compiler does not have the unlink intrinsic, the file is
C opened and then closed with status='delete', which is standard Fortran.
C
C*****************************************************************************

      integer function unlink(fname)
      character*(*) fname
      integer l, iu, ios
      logical used
      unlink = -1
      l = index(fname,char(0)) - 1
      if( l.lt.0 ) l = len(fname)
      if( l.eq.0 ) return
      do 10 iu=99,10,-1
        inquire(unit=iu,opened=used)
        if( .not.used ) goto 20
   10 continue
      return
   20 open(iu,file=fname(1:l),status='old',iostat=ios)
      if( ios.ne.0 ) return
      close(iu,status='delete',iostat=ios)
      if( ios.eq.0 ) unlink = 0
      return
      end
