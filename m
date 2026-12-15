Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80A4A606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WBNjwkcF
Received: by kanga.kvack.org (Postfix)
	id 64DEB6B05BB; Mon, 14 Dec 2026 20:19:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62CCC6B05BC; Mon, 14 Dec 2026 20:19:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53A136B05BD; Mon, 14 Dec 2026 20:19:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 238056B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:19:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4437B1205D3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:19:06 +0000 (UTC)
X-FDA: 85544458692.19.E223C05
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id 71A3218000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:19:04 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WBNjwkcF;
	spf=pass (imf06.hostedemail.com: domain of shoshitotitigonmami@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=shoshitotitigonmami@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797297544;
	b=af8+ZQwwHC8NfVh9Oey+cUi2PHFJv1l707cYZ/fyoLuwaXzsNMRqp5tvPxEA7lEuQ7tHcv
	pQ6ug+HtKcAdUvaNhSQgRY00EQvmSgF0Ezq15RiDqCLM+Lgr/3LFLkNVyc8vIvHBfikGqJ
	ADAyt5KqEqhZuDgh01xYRU0pjAyabWo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797297544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
	b=Cs7CgEX+maAor0iuBFaGXf00PjJ3ph3Rk2cmun20oOJeVnRIvDiNjne8kyuilmPWsjfzpA
	2WPCf4O+OSYrvrCAjT/cODbhBQyZ0p16czYJeOAIlwIdKW9XTpO7oCxZVwc29ssoKlrP61
	7OCfy6PNT/7gGZiYN0etDLZnP+g7pWk=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WBNjwkcF;
	spf=pass (imf06.hostedemail.com: domain of shoshitotitigonmami@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=shoshitotitigonmami@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dabd38cdfso269825d50.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297543; cv=none;
        d=google.com; s=arc-20260327;
        b=G9GshAyLbeLEwqSTuYNB2eEiVMG7ChcfrgRh+lUx1c4gpggbRwBYl+V3bEQvHq6lq+
         wZVycs1NoW3boGhf0OtHZO8Rq1Ulq/Zs1CYSfbSvK/mwrj70X37MUeXtiq7is9ghBPA+
         DtxuauYyqiSeVHhevSd6yjeQ9SIn3CnjxW9wgZ+Texu5smAx65M7PI/gd1dFOjH7Gp5/
         b0vXtbVQbhLrKORPBCnA2K2OJlIANv5apdl5A7SBpIO3Tw5mIbvWaYi3AOK1IpMZF1bt
         2g1M5CDqzcWKNI3yp81awAC8ZjVgAScxRQjLtM7cd/Kx74Bgz1FYte68oIfrLcm+o3qK
         7HFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        fh=yrzUbBgjjWDjh9Ia0JZdC7HPJdjC7Z6m7ClpJMVdaeA=;
        b=bzgpZkPf3EyVwoKSKDUmO7imo5KMDEKLh7rtJJwl2VEgqU8wU+N49s04OTWko+u8a6
         aJ5FHXNAPETozeYFvbMAPLvxNdm93oYvsGbEVOSVnh5YYznmMRcaR2lnz8hphEF74n1F
         5omPnayvtMdxj5uCb4yMjrELIkcrLMS+Pux4VvreWUIrJx6XHlAp3hm41J8Seqv8A3eE
         aw3d+qLVjQU/cH+Hmoz8l6mQumi2phPZkFlsJuMXhxJI4xgf7hVw9AgpS5aH2BaWP9FL
         vKS2GfmtL0JSyP2KV6oGhuPfB7M/mCUVfFTPi3Zk8esXgSezh61ENXqZNMGeb57OkKG6
         ULpA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297543; x=1797902343; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        b=WBNjwkcFGJksNZZCG0mxb7sMdfr6RTx9w7xWg/2096Txp9Bk5QpEbIkEj3pAo7PxP1
         /USoIG0dM49s4I8xJuFfh7Ugtr6gxfVsO3HpNS9keYNOf7cC63XTcRrzUi1R9bl1/Fz8
         HHHT7i2WMftjs9vwKKJ2NVBSBWhr6ztjNevw15JXXzmFVLhDPOX105r7HuPGJghg8uco
         GE37y/fK2+yxEfnHFCc8PzVS/YA2aqqbEqC8mQAdpNB8z1+CUZq81jmsBvbL+cfjmCus
         LiGWx6Yg+6R3AFJNs1luwWJeytl8GTHOfmZGgADQh2AiVey5uEwood7x+izJSg0EUG+a
         2M+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297543; x=1797902343;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        b=JihKaYa9OvO7f2kuWEJxvwc8ZU9LfrKJ4DWu0EIpnHXZAMw3Lz/ncBPkOKtQ5Y4vsp
         zu5xEef6v0S3u+65BD2qX1yvLRFRV0q48mfsJZtGVQJffNFVwu4TiM7S/cxDB4846/eq
         KakROIPCoyk/dtdWbUNh7BxWxOz7luyzrtDmPr+kYT7vXY3wLv4VrAJtv4z3gtGB57Di
         u5T5NmgPiosP5op7IoExqVrHF/MvUxXUj7XxgprLuoUv1d/qTKHX0n8TxnrdbdGWyrwK
         32Ed43o2aqlCuFXixT4S8SWCz8v7z75kAQkGANRQmlwlxH8oHaQfiID+qjzL+9+WHfLn
         b0PQ==
X-Forwarded-Encrypted: i=1; AL+hErFYiMZT9xRAKJCN5b3HkqR6T85++Q2uFnPdt1DxSMoSftJYpw30xkxQyIvGO0Fa+NiUfVdk0DfR9g==@kvack.org
X-Gm-Message-State: AB4q+uFk2C5UT3Q8bGs1w/sCGQDnktmehN4crptNUtMJW1JdjNAAiYWS
	Y1RDBKG4Wx7CXmJALrJ+9MUV36X4oFqasj0P5m8hOEnYn5XvGOoNVjs3AXkm5sM/s3nhxqIKeTw
	RC68pkz80Ub/4/Xzlvenfg0HQph6kfjEdUjrrK5A=
X-Gm-Gg: AZFdTZfXsdlHlm6gzBh3VECc5ECw5shcJRoA9m9j+BD3MDRjhA0w1hGm3lPSjQx+Oh0
	SEcsiXkQQSP9TYm2wXlLrMuKfRanm5vbyyHd6wdWuMkfvHlNo4j4qUbNTJsk4CSt+e+T4Hd6d6A
	QM+tjAs4ATBfn3EQU228uA0Ukxz2OHwaUPYkbsercu32quiMWcrgC1hFoenvy5shFJ+t94e9lJx
	b9mEtQKaY3mfEzS2xDDgY+NAiVSapY5cO3r/Ue38w51rdJ2On4X200BksL2L4L7uDwtWVBTKPC2
	BxGkcNXfAOaMKQzNk8of3NmMwTOuffJoQz/0Fkjujb+1vMM9/usGDgfUHjL5/572iblczgc2mDz
	nor86aSNGpgEA5M7soWBbd5VhJEFGUHC4NXWJQyOTbNqQlQ7IxwL4zaMoRt+AjhnHTG6H2Gw=
X-Received: by 2002:a05:690e:400a:b0:67b:fe86:5d5e with SMTP id
 956f58d0204a3-68094422c63mr303938d50.89.1797297543458; Mon, 14 Dec 2026
 17:19:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: shoshitotitigon mami <shoshitotitigonmami@gmail.com>
Date: Mon, 14 Dec 2026 22:18:51 -0300
X-Gm-Features: Aa3M54rEQrb-VCP5RvShGkZsv5Enjldc8SwiVDnY0v29y4xhDojQWlaFzhwAqZQ
Message-ID: <CAHqYfx+cVa3aCougAnDDdU3nX34q7eCfzEuogYhNGd3WEwkP1g@mail.gmail.com>
Subject: Question about reviewing a ZRAM selftests improvement
To: minchan@kernel.org
Cc: senozhatsky@chromium.org, linux-mm@kvack.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 71A3218000B
X-Stat-Signature: 7147arxnhap6ab8h4za7djwyfn3az3ed
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797297544-136825
X-HE-Meta: U2FsdGVkX19X58lREgp7RSvrhWHvTDo+/Wwr2kb02Y1lvizxsgaTRLpOEJJc0YHgTttMk5vF1rY/b2ag4aW5+jOMxb6EZitjf0ls9AFLBU5rAaSTJXViDg5C57dwhX5qOGlMGrl3jASqB1vQPQhvQQd0H0vw/nqACCiLPgENirqOAyM4/PaBf9/frrhf6eCgVcUF5TW/7LsB9EH7V7+tnjlfKyFL6ygd6tf94SEydaAsxwPh+7ewHTF+VCd5ldp0Yd/+KTpRAy4LLIbWyxz5rUco9hcS65ds3+xq19PCzZ157Hq6Z2NBs6Lj1SP+t0P6OrFtAaoQzafKHlxGlQM3qV11IMtRWiaOlEsl8All6apPDDw0ZbXl0PsC+ej3RcRO4d2A+LWJ7eiWH18Q7SISbg82NO4Ke+A1QJ3vQTqObip7Xw32UIxbyf2hllBbyCwSY2UuJW/vPr9dRuCd91EPEP7lfzg/XWM9gz7onB44PPxOHEkyVQKh8vvT+UtfUZIlxx0YzsAxwUjmkrX3SoIHclG387La8/DxwKn/97g4paPLBnEV+dFzonocwM8zVGsZe64rnK3Eb3rGqCkaqcqDcij7OeGJp+xm7IxVnT62OgP2qLWgQkgno5Y067lfcMHHVBSWsuToHwB43rrfM28cPD+fb4kVHyBaqJ1IHRYzgvD3n5GHl0sg5jr/jS2tY1aezcQPr9vDCZQfA+G+rzdFcwBuvzC/pbiVaPNYsKWAB/037jsM9NcPzoro4fhXtTfaET1pi8ztCJMX51PlmNrvjEwYOWhsWibriQMQ3k/EpE1JUGi1IlfnRukyhKH3X/pRpwF1UM5TgLVCWtr3es0mjzZ1BiAMzQnCE4Ynb/bPqsHqKX4Ok+Et/nIltO9S97DsQehr7qIwI4UuluTMlbONePNVL1XjmucqPHVVh0IOWjK/cbbM9a7V/vEEUXO2PziCXqFY5C//3DPV/63NvnR
 5Zrba/se
 Z6CnAJu+HEb/KKzVRN4vfi4QYMJ2l4QNi8mE+wy3a3dbJ1oaIrCiaopjajMvoNzRjo/0gM+M7VaSmhlYXBdn/u0tBdmPqcgcz2hSZIt9lrJtvah2AU7dijGMTLk4MVqzIFmQVWQCljbL+w18JXkxHefd3e6WWIw6SwAJTTNOfPI1QUdNckwt7RClKoF21v2vUEQ3cSwUjXtI0pdkYCdotcJsjxOR2y4IyqfTPK1TjJSB4wA2XU0Afe+0853rZZIZ5FntGXMcGSMV4wEqOatYQoiJhmw3ffBUfw/0awUJ/N2IS3X0zUh4PCqS+tvqhSzREfn70DUjwadZ0fxOddihNqJ+/8u1vFyWPgPwBG187jFQ716tqtlXbHqA7t9PjV2dAOCuHNYAkSoy6my4n0pc9n08P7VAX/acg+aNni8baheIa/twx2OYm1Ck4R4NA+AAcytKK7+EVU7N9a1UzfX5AEeO+DHtb00QFTl8J2/WChlZMuVwKFdm5xphWLcGcdKb3hdk2w75z8Vy6WlLHrmW4V98EDshwcO3t7ffNhAVIXvnZIOjeCTvS0LKgepyyooGJwIxN8yDJm27BcvdEjYIgVOwJtjoDbMLwGTtZOn0aHaRralrfEY/B9fJ7ysOAmqtnwhPWC5KvLsJKt6G2RWII9gTK1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I'm a new contributor working on the Linux kernel ZRAM selftests.

I've prepared an improvement to
tools/testing/selftests/zram/zram_lib.sh, focused on preserving device
state when cleanup operations fail.

I noticed there hasn't been much recent activity around this area, and
I'd like to know whether someone is currently reviewing ZRAM selftests
changes.

Could you point me to the appropriate maintainer or reviewer?

Thank you for your time.

Best regards,
Ciberspar

