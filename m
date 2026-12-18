Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCE16606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wa/b7gMm
Received: by kanga.kvack.org (Postfix)
	id 950FE6B05C7; Fri, 18 Dec 2026 01:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9024C6B05CA; Fri, 18 Dec 2026 01:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C9746B05CC; Fri, 18 Dec 2026 01:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5DB006B05C7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:41:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C8161A063F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:34 +0000 (UTC)
X-FDA: 85556157708.04.4CBFE38
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	by imf17.hostedemail.com (Postfix) with ESMTP id 001E140002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wa/b7gMm";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797576093;
	b=q46IJzBxln69PTO9acpLP136dxKqJ4NbDKdwp/HYNhTqyMfL6opwomObtr7f5zNx3Qifbj
	Nh7NkOQ/YN9o9+RAqzTzGPNWUtkAFRshu9WJsOZgITAPBlpsepWRpUA3wjmLCt5jljKSsk
	b9lAle9pakEHmRx4gw/c/Oso3aXL00Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797576093;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
	b=dCxupX7p8rueSVA9AyLNuR5o3extn5ypY/b4HEMFkeS9h4eSXdspMpIum55/FoWPozULdJ
	rSD/6wpaWGOvJGmnRpeM6k/MOunTYydl2PZclv4ZKjHnaimzWL3OclaVeIYUsAaP8VBtR1
	LlLTNn8hU6xYdBwzX8CBFW7o8BTr9T4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="wa/b7gMm";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.138 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a94ee145so620751d50.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576092; x=1798180892; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
        b=wa/b7gMmnouAs8ChH2HVNI7phzp1dX9NRzZVkH58o32bFZuuEJYPFH3JT1bcJAAjfQ
         HoMGQ/wZU+BAStfHWQUBdjCNxTqN6d3TLbe2qjrLF/aPwX1HtRawgG09WfBBMP2dnpeL
         4+R6QKkwpt1P5Tq19XdHoV+V5JSr/6f/F62TiXG1rRlZFNkIIL16X2WVzaY6zauBcnoO
         fwp55OeDmd3+ErMhpxEP5yJpjDxztNj8B46BBg5xkaeVdSCwnJzhUAq0Ssr7J+MQbtM/
         XC4e/K723oKNhZHzziYGvHMZ/lCgSZQr5stKMGyxtMomWmKI0UI5BO2gyggiDbieGkUe
         XLzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576092; x=1798180892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nq1Eo2zNKsDpkHSdiK+yK5DXY1qlp3euPKWC+GoYL+U=;
        b=KJaxkq34Q2zLkMlCNMvsbMxccL4vU4tppGeztx5SPwdhyAJYtur79sDCCuY0CWDo6k
         pQR2615e/pD1MeR7MwjajhiS49r8FQOqmiaE6+SlOTwBidp6wEXkgag80td7QwxDmI7A
         QehKKiqi1PhXmwNfg9NTX579TIQBol8r1N1+N8cFoTb3lA38uZ1LQBkxRuGfLR4pAhxG
         rMh8GfDDBTf6BGfbn2NbcstTKz081uKmYExcJ/hgNPFI6GmrBybh1Tjo3TdnG+Ro+DPL
         UDGW90dAu499/zxVFd34T9usvfQtNm/lB3z7hu7vniQudBZSh4HCGgpItNSG+LnmPn/0
         1OIw==
X-Forwarded-Encrypted: i=1; AL+hErHAI2UQhvlnYhivIRn8ZNqHPtuLP/Ag3HRN1X6SmNwgM+lUJuarXDChguaonXd+lOSEzriMW2pxdg==@kvack.org
X-Gm-Message-State: AB4q+uG0hXZhRXqFS/SrNzckgZ19QEZZybdFT1/08vJXMSObqubLw/Uc
	BGtMEb6AaCApfdTJc3dc033zS91xngn2wy2T4K/KB6ucRvwlMZazJY4=
X-Gm-Gg: AZFdTZfJDFpo+cEgx0GHnvDb1hWN1sYriyDgR2jZwX6qr1cHcV/kdRCa9Z1N6FABHYE
	6nh9wNABIR1yk7Ewv/uiUCFHgbVo5Emzg+9sxWxMIyz6nZ9U1WU7ZqiQZhNdA85He8lqicmNSp7
	K+InRMLgt34ZSxfgQQ2EMKLJXEgFR6Sqz+v5HlRJlFVjzTbWSQ4JuLv+6BquFDtB4l3NzW05D5l
	zkc3CuGbRZ4YMwSf//4JCxhtAFiW3w/kSLxkSzLQ4rbjyRlF4CU8eVQHFCZ0K+iD/qGCIbzS25j
	r15ulw0J41N7RHPLkMCYNsXIRjqKab4/gnm826x5xgy/6pCM+yqA/2G8eQs6aD0m4T1aG5uMdis
	i9mjvdcFmZSywPwpqF2rr9FsXGgUksoeyZ2tQcs5YqApKlXsrVDLAIgoNU/JMg1/UDt/Dch7aGn
	TZ2XWbpnh44cLELAvEZySdjGsRWvi4GLz4z15qxQiv4cRnZV48ZV+eR4852+1MsmcgAsE3kNU36
	SIAMVujL6F4jGlGmHgzGpX5O0Ie8SMZqVa5+2zf/fbfGexwpYVeJ25pwgQ+dmnwWOjuXhlakMEj
	KQRIHJ+JE8Gzlyp69UV9whFTMFzrAXfKv3qLqa4rJUOv35hOFBbaqtADEHdOaKtyhuaDmQjRh4a
	CNwHdPGxiEqAbCYhl6w==
X-Received: by 2002:a05:690e:4009:b0:67e:c98e:f866 with SMTP id 956f58d0204a3-680bd5c3657mr1470261d50.57.1797576091908;
        Thu, 17 Dec 2026 22:41:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361b1dsm4278351d50.6.2026.12.17.22.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:31 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/core: apply probe_hits_wsum filters to node_eligible_mem_bp
Date: Thu, 17 Dec 2026 22:41:28 -0800
Message-ID: <20261218064128.52616-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218050622.184076-1-sj@kernel.org>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com> <20261218050622.184076-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 71hn5ckbw3dpszye53iw8bz9tspi53su
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 001E140002
X-HE-Tag: 1797576092-887045
X-HE-Meta: U2FsdGVkX19e2GkSNI2j33FEnJ+a9icQhUSdbmT42GsAiAUFeVqX5RtYzxojNB+ESMWQXbIwbTDc7PIRt45mxcQx06jxriGTRTFEPg94tXVzTPwWkQoXWLmw9aFQ16iXUfKU1k4NuqAbmtfKk1qdXm213Zd0SwVb0oVfqd0Jb86Uj8v97A9tO6YsMw7SItneRl37OBsDgQ476PW83CbyoQ3v70wOroNst9MNZR/WBYPpO1pmP2xOOeiB8CHoCVxK0NP+JEAs1cahDjiDROB0gYRwirJOWwjLjsGJgiPd8gq14wt4y9xZ5PhddT0ulyWMlDmt6nW4tK6GgLcjC4wobJlFI5hBIAHh+Wf0ugjW/LkEJSaXWyVeFSPHg7p6Orhbs9ur9uLM2pXFdcfHEauGDYajYSpKRk0fauLRhNMJGNS4eLtmwEdAcg5AVEQsHRjVGklGeplORufc3Qjqr2F9e5HxagGTTJB4Js2WSgOKuCbiSuW9cQfnrzqiwvUvlI6Yddby2TRW0KiO8OAOLCu2HfFjajxG66o2gPeKweLvB7YtN8ov/n5qzKJ2mFXVcQDC+7e8qZKt6PIJ2LigrNwdIALJGSqUdI8AQmvYPJAbYU1wquoNP+EwiLoTbCZiadOOLTuJhP0vRCHKhf6r9Y7MQJu5VGJ2crrl95ksFYYHx3S3x0r4H7KQYRKYBcobN6YdK8a+userxT1nL6Lblp+0jVdM2X0CnZ5i5SkIsqTLMJMsOxU29/HmbPLzZBsoeNieMDVmQ+YtAuUVyDtqvRwXJFz3qxvE5Py0VRVKdRbZbj+aTk8EzsAQN8aWM2DAr/k1zBhygOpI2LxfLPFxf1nXFfcPHPZ37RmCLi7GH3NBgWBWeEyCbeNjJHbZYe5XPhDJ4ClUW97GtGN6soi3mLfkw5aNWwDQOEznP1O1wqL4ttS0xH2DKJJGXMMuzO4MkZ/8+lTJX0cu3Ph12bV0nq6
 WxhUxDj/
 Gn2/+wRw+3F0d9Q+8vKkfGN2qaN2/D8p397nOTs3s/scShUWW5zJkoVH/mduOwhHWOLRVieEsa1IfqgY1+Ae5NKpvdeTxZH0ZneiTPoxpPnMUMVCDW+pvZF7THk5ufl3wSTe3IG/SngdbXNwl+DGyPVlM92+3SubEOrX7CfiIQ4IMpUjEFsYHOCMdeVgi5iKgSupY242I8lRnv1hfD5+KNnk/w81vkfvL/Lz7E7Opx2KLY1TX/p7+Dm4OdQAaUE3QsiiPJfUdaHFSdPG8Z/qs8zcrDIvORRTzI2nP/52XMGILk9kQXrhlwvy1lolMdZtQ3aBV1dTZVFOJ/DCCNxPZNn2pJgF2O6TEzyMsOtfN3ZDaSqY58VyBRliJy0bSyLzeuhWTBslNztve3V3fCeujhn4tmRCNw6KEmdjiDPuYccrUGJNttgOTId7FTIQbXbkj3AOI4u5/Lm9dMhoUo5sbKDLYrARNp3ozZRxrV/OYZYUyLSn6BWo7/sdGhi5SFCN2gt6U0KJ/x4EFi+yyOtFQykexTdSGEEF3i6zZxjopIb7+9778QeqRqy9kXUkxoBbrj5MJ0BJD1TwjNkaM/FAkuIIWICnjT2kuxDRd0H2G7xwEc7gInqLp9upzn7Was49+wIRQifR6/NUs3b41R1gONGRiHiy+bbD/SNxnnMiDKMnXAzrP07U3yHjfmFlCivy5QJl0zqUR9fPuDBfp7bU/mO8dgPxlTCQbGo3bvnvgbtAb+Fseygl91nGpFcFL90SQNPGhAita56yu8sg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

That makes sense. I scoped v1 to probe_hits_wsum only, as that was
the immediate blocker for probe-weighted schemes.

I will fix this in v2 by applying the probe_hits_wsum and age_ms
core filters, skipping only addr and target, and update the docs
and KUnit test accordingly.

Thanks,
Ravi

