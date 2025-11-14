<!DOCTYPE html>
<html lang="en">
<head>
@include('layouts.head')
@yield('styles')
</head>

<body>


    @include('layouts.header')
    <!--================Frist Main hader Area =================-->

    @yield('content')
    <!--================End Map Area =================-->

    <!--================Footer Area =================-->
   @include('layouts.footer')
    <!--================End Footer Area =================-->



    <div id="largeContent" style="display:none;">
        <div class="media tool_content">
            <div class="media-left">
                <img src="{{ asset('img/map-persion.png') }}" alt="">
            </div>
            <div class="media-body">
                <h3>Sandi Williams</h3>
                <h5>21 years old</h5>
                <h5>From Paris</h5>
                <h5>Distance 16 km</h5>
            </div>
        </div>
    </div>


  @include('layouts.script')
  @yield('scripts')

</body>

</html>
