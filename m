Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51656606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EbPSOlWW
Received: by kanga.kvack.org (Postfix)
	id CD93D6B05CE; Wed,  9 Dec 2026 10:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB1556B05E4; Wed,  9 Dec 2026 10:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA0566B05E5; Wed,  9 Dec 2026 10:02:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 96A8D6B05CE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:02:22 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1A2CFC0458
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:02:22 +0000 (UTC)
X-FDA: 85524760524.15.AC25B02
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3F05FC0021
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:02:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EbPSOlWW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of ackerleytng@google.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796828540;
	b=QTv9u9wadjHESsrOSGDQA4TmjhB1uk8Eu2u8dkCWcgwJ6JrQAhYJair7UbcQPBH6T1vAy2
	M1spT6cmJO6ZBd+Kw8cRwle6wOyuhFDHaeGK8V5VIulBWtc6LtQ+4736RkHJWTlPAG9CdT
	vmHPzvjilH/d7/HBzvnI+o0g5NtKyZA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
	b=INB1zROpM4YdNtMKRHoSF5gGBdPFQC9U+JZuoqT+q9INefdixcnSoVfEmYgMuPX3rrxVi4
	c2DWD58xOl4+Vxo28WAI9+Byg2rVvJHUgLhWW31jHd6g1CMXqMafSC5ZnCX0h6Y4UwjZfh
	VJa6VFl1k5OzmHtIhkIXQmjyk3iGk6A=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EbPSOlWW;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of ackerleytng@google.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so838577d50.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 07:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796828539; cv=none;
        d=google.com; s=arc-20260327;
        b=KSwtM1X1iyyfNRhdSDsTKxomPjC6UT4r5K4NWynphWDfEt3sKj+3DqLvqbqnC+ACoi
         +ZFKRiSxEFnKDAZUcrWVexcFCKBZx4D7irZevt5Fwm4np2lgpV9/DzGavKSkoLQPbqbd
         vkMkpXMk1J5sk8FjV7N06IcamXjzkf2XqVCT+qQYFwjjF18FpMqjHeNJlkHjHNZfM2dw
         NCQOL/3TVrvYmiz0xHrmlm4NHXNxpk5ADzsoVv7XprkCISsuHLPixwOkH9Ax1h+33E2d
         zA0/BcCaTCxLTeQ5weNiv0vjK+A4f3XcN2aRIX0yHlzzNqXWIDQau9AEiLOHKpvi/UcR
         IIEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        fh=osbNqRVeUnA7OAHjQoEGeGLWUXehluMRRc34DH9XnEY=;
        b=PA3q1SSF2tJkAPdI0mt41kw/Oh/vF2rK0UHows6Xmsi4FEYAWhIRNh2n2NAgkYlrTY
         tcLjzl58euAttA3NYyd/45o1X5Ltz8YycjQybSntOhhpV6KF6q6M3XsrNtLKGX5OmmRc
         M7oOqYDt73vizYhqpERJTqJOBdlRrjVZca7nwRund3nJ85dpMzuEGu33lOJjtRvVa0g/
         qiCsYmXFz/6odh5Ute02icCn+fFBo2ozo05TRITP9TYRyGRquD+fddqICbXEHKcZYpMC
         9V1m16OV4Nj+JTOHuaO/IHeQt+ToKxuOgAI0hLFdn2912tvLCBVsatMP4rfQx71RGD2y
         TfOw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828539; x=1797433339; darn=kvack.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=EbPSOlWWKn5mFnaaJkIj0EX3EfFrOR6K5zrlirFiqTnJQ9dGgwh+RZSmbn2+lyiizl
         iDUR4+eCDcOcgmWnuW0XPCvlPFki/jrhBaNZpBa00BdekjMLKnXJ90MhlqsICRBPbibr
         7TMVHYpH0mnMnzmYtVLS1rvFxEkJHGb22VMa7oFz952MAgNDiJERjtbk8X+rGeimhCVl
         H0r5WSeJYfkDFTNnA9xKc8DevsRzZloFD29B7EaizBPSTUFd6e8dGa1GxlgwzJt4nQjY
         jFRbZBfz9NrIvHK9pNS883vr7gpEn0Rm4XeCEpNjR7U9cf3/xBSVO5zCKnFoTCW4467I
         zz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828539; x=1797433339;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYsFCjFGNWt6VnN2292JG+pnjqt6hS8aJwDcorVShBI=;
        b=rZm1KHNrdgmN9MesuFMgGcX3xOOws+l63mOdyGjKCFcpit1WFMA9S+Qy3FrdkdIMTR
         ZGAbqrPxSaKeXgL6Ius/aSNE+g3ZG2j61k9xkxM+16Qv/Z5e3rNxTPKVv5DF8SxpmbYa
         4o0zauyvnNA+G5J4jGRSkvMgph4Nvm43eiCmHEpkJAQCOx0RILi8GjYb29qAh3PsbX4M
         tiuOHjxtlBaA4aVSWbCjCmBAAdtcWDZ0amgx5+7prEPavgS+U6PP7pCl3IN0RLzrKfQe
         SBBTW3zeyMduTko3dzoHHUV0/1JZhOaVY9OndShT1aWXwWxq7v63qCYhxvEQFLxSL/vw
         KPpw==
X-Forwarded-Encrypted: i=1; AL+hErGa8sE9UYBwhhKvNnxkQa0/Oe4lRKx2VBFPQI7Nzr/F6l+Fq5RmMMu0FxwGKnSvPrFSJeztRtIXZg==@kvack.org
X-Gm-Message-State: APuU4Z+ObJyD7nfPLo2kIiNQCa4VUmsFeQJo83m18Cm4vZvT+F8eIrnt
	9jYziHachi5vvNpfYreIOaD+w+7xlDEXMbU+48ZLm5H5qRF8tVmm3KkiW6geaKWBhlZbGqTHB9S
	fL/ginEyhNg4oIiRnJGbyp2hG2820hSf+JRMUF3I6gEZXXhgkXTCKMBIRREY=
X-Gm-Gg: AZFdTZdHTcCom0eH+BRZvSf65B3bwx+mUka8Q/oMq/RhpCSGAW3ysE8LE70sWgzbMsn
	dBPB0c27MUUza9XZd1ncb+2CEaosy29O+gG/jc8eQYeVmqyDLGjyG2Tq0LlTQxOxgKGfWJRlh8m
	UiRCPgd0EoKjRDGNP3mlN6oGGzwfvTn1lclkJpw1db/LymiwBhZN9y9yr0STrTsW2SGki0QYDee
	POB2xo5+dCj1j9U6Fgy+noRApzlSouCR8l3huiQszpEpXgKQMGQRyQ6B46Dd42iFPufo4ZmP5cr
	Q7y+Wz2Qy2Ft9P6DmbGNH+vv5BcuChBCAhp/c1f8PmawmSSSjRqxYVgJYZM49mNAqyc+x9HOdYk
	hB2j7D5EQNmkv7IOvkMa/ClSrjRhoY8THAdvQRbeaUmWlKdLvjiPV+ciwFMglDCY/TEzmmo0qh+
	ckJnLHwPveDbU8
X-Received: by 2002:a05:690e:a43:b0:679:c916:46eb with SMTP id
 956f58d0204a3-6802da59071mr1119692d50.20.1796828536367; Wed, 09 Dec 2026
 07:02:16 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 07:02:15 -0800
From: Ackerley Tng <ackerleytng@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 07:02:15 -0800
X-Gm-Features: Aa3M54oRHapg-kl_Z5rkjLJjzJgMbsB3dPhGoI2u53ra6IkT--kLdQ5-afPa9rE
Message-ID: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
Subject: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10 (2h earlier!)
To: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: tam5gsshfnkbtbgaef867cm9um53e9nm
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3F05FC0021
X-HE-Tag: 1796828540-6842
X-HE-Meta: U2FsdGVkX1/33th/Wx4ubpGiJfy3ZvPpCqfn/f0gm1BBLWoTERTrWS81i9AxnvL4rApQdVHVUlBoHrhH+EWM1TtAekmhrBHgCSesEHbA6pARHtv77ocX367wfD8DHb3k2Pkf+qMiO6WY/ToLqhrF8DD/+8FQDziwNRyHsN1rfpJj5jXSMZ33aIAXgWgPZRIAhsbpmrNssnbYjzw2mQKmvPay/f8lN7FwZDoNwDm6driEBbKCpJX7KcUshLrGSt307ZpnwP5uiQDkqSkqpppeW+Odwfcn0BoFLMI9WjQo8F4CTGqd3jytpVL+IfNkC6BOp2Jqwn59ICTxYVrLk0Bi7x2mlRGpzi5tGpbjDnrXFJiCCu9Nmv1Mvhajkb7Lqj5QfAvKAHCtdwPMWWraN9OxrME1r9TI3dhN02JyOEvU1m1mj3Xot4LuVX5MNAGRgicZ1E/2mF4A7ZhbPIBRCnO9765UO/RegNJYR8CnmYhhOn0RwMGvOtZRWSUvQKhiDTGibiAJiOXE3mwg7urR4WTk4XJv5ThBpxoz6BFy0Xh/8g57ma99hzKXO8+bmwVjTiqzlyH8futV+b9Eqyh9rR/WJ6wN3z+WNcYlcdXcnMoF/ezIy7zn1lowUU9gW/qD3K2Pu7IxdueQcnWBXlqy/VlPSIahmI0wRvz2eshCRnjPJ3RzL0NVrKQk+xgzC942ExntTcWv/T9/BgUWZnsT5zU3E4TZHFFeXebz/myVwciKOOwbL2K25VQJCjPGIk8E8RBNOw0OrSP9/gL/13S2898CTt+gD7RBl/RuRpf3+CR9yfFS/sLE08cP5IwZJVIhuXUxlBpH7KxtLKjTyMdb8JQw+7SiX4qV0Gzg+C23O14S+VuvExRACsjOxYbHiE7d21bfqn9+QdsixFtJVz0BX/+fdZKexdMDY7HqU4z8C7KKLIfrnopMF00nELDeF79cP4ksk2cD2s3h29SQH0NuNjB
 Fkrj39qq
 Ycfm6/FKec79hPj3/WuLpHNwx7mQogoXQ37l2hU3e326Mc9a+qHo6LenQj0AO6P2B/CPS0YIFSdgy56O21AV4cpy9SoX+o7uWWnV2YBp6avzX/002egKBcjpe81zPu88oSJCbOjv/UQegNBB2vtkPr/ov6kvK9WihO2iT9t80WNGGC4nO5jqV85C2L+3xvsiHUYRHdVIEatNfUPElsHZRPrGolKSnHp0108eZihncvuSVln5ILY1qfHYPzdUgofGmtGu5VUL7jMdAunYXl2kRDyUYXXDXcNVtd/Ob3d9EgiUf6QchrviaMfFnOljR7KfMCpWsyTJ7ufj1zKsob3vOSob2bEL50COAlOBTU4uV6RB9oeTS4nxVzkArA0mtwfutrZ4mfAXtbj+v35T11/5hj1zSuzuDxcUyuIjkkDuHKk9KOUChOtqjRGv6BHmS9HWb9cWkq0VxGBEWDgENUvtdw6LjgTHSl7On0Px90X99Cl2ZwIF26mgMDHys4w7SZozN/LFr2fUE02tMFVg6gh4ctLztJoKUzBbl3nwNwHhK3EKP3ZV4Cm6yfNuoa2KPnr+Yl1Sbxm+eXlznHAhLNHNnJ/iQdGcx5E/0QzUrIrq0kiQDfZAtpLM+Ua40+7ZlBgrN8R9hxUftg1Lf4qc5cqqxk+hrOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
2026-12-10.

Please note that tomorrow's call will be *2 hours earlier* than the
usual slot:

 - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
 - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
 - 10:00 - 11:00 PM CST (China, GMT+08:00)

On our agenda:

 - Plan for TDX huge pages (Yan Zhao from Intel)

We'll be using the following Google Meet:
https://meet.google.com/wxp-wtju-jzw

The meeting notes can be found at [1], where we also link recordings and
collect current guest_memfd upstream proposals. If you want a Google
calendar invitation that also covers all future meetings, just write me
or David a mail.

To put something to discuss onto the agenda, reply to this mail or add
them to the "Topics/questions for next meeting(s)" section in the
meeting notes as a comment.

[1] https://docs.google.com/document/d/1M6766BzdY1Lhk7LiR5IqVR8B8mG3cr-cxTxOrAosPOk/edit?usp=sharing

Thanks,

Ackerley

