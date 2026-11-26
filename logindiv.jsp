<%
    request.getSession().setAttribute("TOKENPAGE", "yes");
%>
<input type="hidden" name="org.apache.struts.taglib.html.TOKEN" value="...">
<div class="modal fade" id="loginModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog login_div" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="myModalLabel">Login</h4>
            </div>
            <div class="modal-body">
                <fieldset class="fieldset_area">
                    <div class="form-group">
                        <div class="input-group">
                            <div class="input-group-addon"><label for='loginEmail'><em class="fa fa-user"></em></label></div>
                            <input name="loginEmail" id="loginEmail" aria-label="loginEmail" class="form-control" placeholder="Enter your Id" type="text" maxlength="100" autocomplete="off"/></div>
                    </div>
                    <div class="form-group">
                        <div class="input-group">
                            <div class="input-group-addon"><label for='loginPassword'><em class="fa fa-key" aria-hidden="true"></em></label></div>
                        <input name="loginPassword" id="loginPassword" aria-label="loginPassword" class="form-control" placeholder="Enter your Password" type="password" maxlength="20" value="" autocomplete="off"/></div>
                    </div>
                    <div class="form-group">
                        <label class="checkbox-inline">
                        <input value="1" checked="true" aria-label="ckvalue" name="ckvalue" type="checkbox">Remember me </label>
                    </div>
                    <div class='form-group'>
                        <div class='two-column-1 sm-two-column-1 bottom_space2'>
                            <span class='kp-dropcap lable_font-1'><label for='txtInputlogin'>Please fill the captcha code</label></span>
                            <input type='text' id='txtCaptcha_login' readonly class='captcha_text contact-captcha' maxlength='20' onfocus="javascript: disableCopy('txtCaptcha_login');" onmousedown="javascript: DisableRightClick(event);" onkeydown="javascript: DisableRightClick(event);"/>
                            <input type='button' id='btnrefreshlogin' class='refreshcaptcha' onClick='DrawCaptchaLogin();'/>
                            <div id='audio'></div><a href="javascript: speakcaptcha('txtCaptcha_login');" title='Text to Speech' style='float: left;'><em class='fa fa-volume-up'></em></a>
                            <div class='cl'>
                                <input type='text' class='captcha_input' name='cap_login' id='txtInputlogin' maxlength='20' onfocus="javascript: disablePaste('txtInputlogin');" onmousedown="javascript: DisableRightClick(event);" onkeydown="javascript: DisableRightClick(event);" autocomplete="off"/>
                            </div>
                        </div>
                    </div>
                    <div class="sign_button">
                        <div class="col-md-3 sign_left_space">
                            <a title="Sign In" href="javascript:submitLogin();" class="submit submit_reset">Submit</a>
                            <a href="javascript:resetLoginForm();" class="reset submit_reset">Reset</a>
                        </div>
                        <div class="col-md-9 forgot_area" id="forDiv">
                            <a title="Forgot Password" href="javascript:forgetPassword();" class="forgot_pass">Forgot Password ?</a> |
                            <a title="Subscription for email updates from SEBI" href="/sebiweb/home/HomeAction.do?doRegister=yes" class="forgot_pass">Subscription for email updates from SEBI</a>
                        </div>
                    </div>
                </fieldset>
            </div>
        </div>
    </div>
</div>