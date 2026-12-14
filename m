Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 422EE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiIs41iI
Received: by kanga.kvack.org (Postfix)
	id EC11D6B05B7; Mon, 14 Dec 2026 13:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E98226B05B8; Mon, 14 Dec 2026 13:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAF8E6B05B9; Mon, 14 Dec 2026 13:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B6A1C6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:25:01 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2965D4005F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:25:01 +0000 (UTC)
X-FDA: 85543415202.15.7580E8F
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4A9B8120015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:24:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KiIs41iI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272699;
	b=w8cNDa06kHytodqPHdLuM1Vb2rsvqBxf1UfOMyCwSNuznuI67WuJBfIR93Ejlvjl7zBcFo
	k75DTyhefS3XaSAS9181oAaY1z5TGv4fGXSiFwryXGEcWilPRJn/3McHpFm8Cp/1tFAt2b
	WZS2Y4LTaRdREKrVu/cNkP1kOsOjxvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
	b=uU9++5oolTVLdXDIZPkYwv4L9BVyTHac5lkPS94sznZ5HPJukXpJ0GAi4U6GyYwx+fYAXQ
	L0ffbdTQRtSbS1Bhb+wJyZUJU2YZgpUU+NCleqfakaX28IMzs7VKOW0sa2g3x7C77kWp9+
	JjQUqCBjP8Z4sTJWl3C7aume1ab1edc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KiIs41iI;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so15119995ad.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272698; x=1797877498; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=KiIs41iINDQCqL7aNdsU+DjbZe24K4eeYdswzCe5oZdS5Ds+caNA2zsLXsDoAUP1k1
         mLaKFy6QU393f3Op+qXxc3fwM9wYsT6o8s7VksDE8RJT0mIwo0cY5AQrO7SRKHlZfBe7
         wU59y4TlW04t0v3nkMel+57IZpYhyoVbAubZv7+6mJ/35f9JOOZW3+b8xilQHPK/2ekR
         oSfx32RDKacak1/83xSi0VptfVsDL1HZ+asP6qg++dTblb1q1BoZpxU5Cn3NYXjJJChN
         ioJvpHFCfLf5S3URPH8e8wwfKVVOB52/JQNvT7j2Bm9s6cTJ+4aryOzuy5IPHwiyGXT4
         3SMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272698; x=1797877498;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8qddOiU6bU82hEgBdCYtHEB7WPbjKms7yk6Q9zKSA7U=;
        b=ZBnFMZNiMipkNjcF3vhWy+NDI9DVp9x9DK52mliD7t6huPfbeez560jZ+Jm2pNF+Qb
         BXb6KLWxWHJEkO+7+nxPjGKmpMXmcEUekbNC6UlDZ+QXOOtCqSld2lITEL7jrSexn8Pe
         8BwjccPQuZ30FqEy21wAtD5zumkjY1AIXDPwU+opCvQmmRl9I77VTp2jykxkw8bq5U9D
         hd30JgPMpF2AWceMpaTYgM6lFsINA3YLq7A6gWjZdfIug7qxG838RR8m2OBPMT0OJzlt
         uOrXsWan4k5QolhShjUDF9qfcRPV/Vr3keAam2jW+wh7tjt24v+IT4B4bSx/kZW2pIfX
         5+iA==
X-Forwarded-Encrypted: i=1; AL+hErH0Ws9T6xR5HtBDYym3ULmyQtRg1r25ceJoQIYNxSJRvO7OGzIQ/mfVhX83TwVbSAHMlmuM6K1rKQ==@kvack.org
X-Gm-Message-State: APuU4Z9pp+Rab2M+CEUnB28L1aPEsgypqFU93PLBaI/4XRiAUG0AM/Zq
	+oi0hB6H2ll1iIq2jrJrnsDn+0ybHgqhExKpZzMlJKIATAF3+47+25ZD
X-Gm-Gg: AZFdTZdHsiB81P9xrcCmk/mEXD1kOa3fzcFUcXtog5DO7CtjpzRPT0QpR7BRDMNwgYu
	FkP77g/w9lUQIIzRV+pK1h3ky15eawLKECbQE/ETKNFemZgG5IjcEFH/e4AljXVOG5LSEI37GT3
	qCyHyBdv4GvmKPMnHod4IOBgnqB6KSwrgVjdUFcD4CG1d4hMKI+ztxjbl/KsLtDdq70TxAZNiN6
	fQzV5X9yjGTe1WHlcUZ5EPNZOS8iqLYZQ71pVuZRRUA6vnmlluHMnzGMYgFn1bgD0bj/Nsujayn
	PPEZW6C4GDA2uX2gqeKPO4tFFFRgc6nzezFTSkBK0z/bGW/dU1FrixpdmthfvOCvJ6eSvRa2n08
	QVv53avoDhtY3c+m6bss0r488HdJOVNQXq9cgIESs0ZKeVOIJaq1HHp27hNGTN7liFe2kK+oSMA
	EKDt1Js7vZdqBI7Hwo2vtLi1o91rR75p3kI5O9FMlLPjIkKlqkojwxhwWSmHuOy0lw6HEYUbAmc
	ew2lq5xEE46ww2WaEQiD1n16EubdQFgA19dlLZbmWAzkVH8SoP4JRz8fIikFTUVF93ft3A6afG8
	LgHDn6cS0j67ZJy4JwpXykeDQtZ8ZYDgNgzGMtnCEwoMMDnxqUwOIJ3O0u77/RjQgXXc5CoF8j+
	gUFp7f8pCUO9EFjizB9dT0Ef2q0jO2c1AknbfCAoKbOgZVe0JtOD3J5TY/oeg2A==
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr6717438637.55.1797272698048;
        Mon, 14 Dec 2026 10:24:58 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156642.61.12723590220041605912.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, sj@kernel.org
In-Reply-To: <20261211133750.62094-1-lienze@kylinos.cn>
References: <20261211133750.62094-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 4A9B8120015
X-Stat-Signature: biprhjxyno719cpwyihj1jxaeqgmtjf1
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797272699-475472
X-HE-Meta: U2FsdGVkX1/437k8FQPdCa6eKOSWTceR2iVx8KpWKGiTy2xz/p0TTv0HhSK69cuSyFUWCERirdRTEsD/4HJxUcYcxHJ0YgZOOM6jIsjCAIQLiuTE5qOLC/lKFMuH6AYblplSPmocEqry2DaIYhS/2fqeiRDxNxSK2nHkEc7p1lM0cOXSdxT0TjHsMFYeh8Uy+tXpRmqcrTyfKN2hcly1aarsqlZT1H29hu+4SfwQrhNvvPhNFLU74eY8D27grJCwUgNb0DPnZhJdwbY1tEqrumtbRBCDQ77VBI/3FmRLbclU6yD2YTSFZCMWWeHiD96SP0O5wbPnys9WHTRFFaT2yV8zaqeD17tmgGng7cm7Ce8lGSynznsC0LuqhYwVZRGNsex0GMUUqdZZz+YXWeviGBS8HOTNq9A1g70/vP0sN9S0M+cscvjlDbO3q1xhAPEnWEPRP9xllQCFNAB969iIxHUMkEEbJZbAETATfk/xig98/XQhj2cQRXGGnSWJ2yssPJu/Sqy9BTCHSigyELPMHyKtbV8+Gd5X2Shrh1OWIReqYgNVFTCbLQbno6dlEIiWdOemTrhifdR8cinbJPJa4ZnFP9syU9ripuoLR4Iw7pyh6Nje0mwi9bGP/EJH5bS5b7yXboCs6rgWlEW/hFZNXvY8hOZm1usy7uKSrli2pKixDhYR8ox4LzdvmWkqam5hfrMWeUw734bcUCgexhFPJiRxginKv4yCO4Uktc+eTf7eU/wcI4bfRSV25JvXJ9bh3VOvS8bcllJO81lGysDM19Hu4Rr21iBAYxpA/vn2dfcV2bBWPIWDL2W6yKVftgKXYhNbql12h+1T3VqzgNzcg1RXX6jsptoX0BeFmM+FK8pooy5atDuV9P7TUAwyUYh3o2TFW0hDfMHpsE9UK5nnKdVc7RAww4qXuhsYnV4oOw4cx7jlFdVAsDaL1L09Fcq3Eo9IdfqLpbuqTgO4hPE
 IxgLAY+d
 qHaa9mH5b+BaqIw2/bod3mC14VevbAo8s54wB5k/Y1tW3wffHbnS2AQI4axoIZ32QUDwIFdypSLzN1YZPaCL8dkw7tuG8hJLu/dRoomzCe/4/XmGVPt9oZ8gGfft8icwTu3o5XYqhxNcVWzmB2Kouf2sjwOaCJAOpRS4ffxM15Tae8XkyF08nxvlPkjeDDwBGWvKlC91UJRXTKkRIuxFt2QUQHSryrXlF1+WmwujHrCXYnedOMbRhPWo4qrsfUqvDGbmhvkkkiYrQmG0cewcGCi8GkS5h+tm9Vf1igk7UgwhX2p1ofvZliGfGzvGIv8Rwcq4B9bgVPJdY4JZXlfQaTMDzozUoyB+zsj1u6k2tsWTevwqcl/X+z/ZUz1MYQN0dF0pGcxj7B4vKD+JT5YWts199UlU6FEMGzUMpjbUhb6Q7ZMvR+26yydsGJmeLA5mckY6fiXHElgbLGLe9wa33XSEMdW0oIP0+NFyrC7dXa79a6P8Ym1pkPnWRgZgjsKla4UKfxoP/L8pWTmuCXbyNk49FEByaTcoayy2Wzbg2pEJ/x3SUGH7XjNOdOqs3s3fI83FabRXFYISKNUl28Cs7a4lM6VoUqo+ezAsPvi5SKSyX1rpITyxhcJ9ImGZDS7BGBC52RI41TiHi5S4vewUBBLnIoEMD/MD8Ir4gNidZT7HZjt/yaez50VbTp+iQ6ytqZi6ueveRafwB6WMO2vtodw488nGeM/rXHhsE4Vng7JSNfQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li wrote:

> damon_set_target_pid() has only a one-line comment that does not
> describe its parameters, its return value, or the ownership of the
> struct pid reference it takes.

Thanks for documenting this.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

