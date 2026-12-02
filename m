Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13FEB606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOI3nL43
Received: by kanga.kvack.org (Postfix)
	id BC22E6B05B6; Wed,  2 Dec 2026 14:48:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B72DA6B0624; Wed,  2 Dec 2026 14:48:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A62556B0625; Wed,  2 Dec 2026 14:48:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 787CE6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:48:56 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 13558A0174
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:48:56 +0000 (UTC)
X-FDA: 85500081072.04.2D38A79
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4D6764000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:48:54 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zOI3nL43;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240934;
	b=H+XekzRKteq3WUwNUnaUH8xYmeQn38N19Mg4tOWuJdIUlImYwRrE1sZhUWuDlOkfwFv6ay
	VcEl70VBkDL2zo/NzXcNdLJJ/6xmpriGmXrjRRNM2mHie72CsntzNOG1fleH+vbxOka+6U
	aWssEYrcqFYPBD/EkPXxjTsASMTRBaY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
	b=qYzep4jBkKqBO+CvlL2ELFrDOENVnNGPWKN92maskgMFe8XD9R07t/FYM01tcUjEs1WVvF
	8bzp9VL6l8Z/Jrk2p/WvpIFE64iVb7OtPiWSeZRssfWOjMtHIYeGw2xzc3p/equGVwyAaP
	3nF0zg1Y3eAFKDceD6hHFM5ZNBxVEd8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zOI3nL43;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04ad2c46dso80479495ad.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240933; x=1796845733; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=zOI3nL43J8BBRqYupai34uiNDAyi5+NPVi6DRdWzyvL8a2LW6GmL6a+PyCRCHO872J
         ft0DjQYhAwIKc+GgsizaD0r3we192Ial7UfFPHBHsjFrOPKHA2zh6pdbewILGXlxnXnp
         vCi/LEXcR992vlpoEJ8l5wMY09iKOEv3TMi+X5zQWFIMxIvEkWt606LsEJk2CNkMEhAi
         /pxNSpV2L6/L8hyp72JjRQfHNN5WVJdblDTEW90CR2KEPywf5KlC1aP3u3CYIHcMC2Jm
         aFHjz7jCsTazPFsIJInzePrMtiE84/fRf8wB0DgYjNqKX/Db2ZnGuXzXmkxK4LpC9s54
         gsFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240933; x=1796845733;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=DAE+0zUWq2FS+8zkWqrTV6pLzknVDqaTwgI/MBdHVjzpHqx7se+G905K0AYLNU9niY
         ov8oybhE684Hf47DPZDymfjyJduCoE9kDW+TUWfwZVN5+21EGjZeNU0ghyb22ybqYRDg
         xfEgE5xiwAQzc2C/xAOQ/4Ave79QhvKzYrDTPaEpTZjk46Hp5gGkLsZu/6uA3CgW2hOv
         Ms1HuFRjbfgfvHrRsuEs3Bp3blFIGd0ShHBGk2lHmXH58e5fuEvoTk2P+RiZlcalj2xS
         zIKc2mdj8JXGI4Nxa828pAWudt6ZZvj0c42JDWKeiVhIexj/6Eho8VSLUjsA/JDW9kzd
         +DyA==
X-Forwarded-Encrypted: i=1; AL+hErFKS8MFzLUV/qTBHAH44gkn5SbIPsYDjx+HuBCNQXE4OM4ewSOK1zqSdJG5xs1mqJ4ZlNXcWqYrLQ==@kvack.org
X-Gm-Message-State: APuU4Z/FY5MDizzNKiHPbdUo7ZCJiGVTRmRu+/GAY+bMP38G0Gztlks0
	fUj66mt9mFxf3MPcq7htsLZjuntPeOem1m2nQ4PTARpbnK+yDUB3uwcV
X-Gm-Gg: AZFdTZfnXBLY+al1SzbkJWPzxfdvI6KgUJkem/18hlX+deJ+u4IaTmzS40kE6aMxB3Y
	WlsXVIvHUNVLC0MIOB3hFgZZ9A5fO6qrjtAfkm3uYblCp5DepqYEgjd97qns8dYMPZ5NUTKw+jN
	tnZaC3oapRlnOtPSZHm2yIadCOXFJFUUETjQ0CyDtYajyHFGzDIj8gnyvKQM9mguE3DV8v02j3u
	aJN9dXw295A6AGPMEn/esO/C67DwNKstrKWrlyqNjlzmBqZ8NdGxHRbre4mO55TZxd6uzNvP6lr
	12pdTLKe4/M2R2ZnT9GFpSGjRIJnUdjiM5vN8JRrnCuapdIjgk6ObY1N9dW7sC0PlybLo1lOJb5
	CHAOhLY80u3lLlwzhlYYad5+TR93RRy3Z0an1EZASGBZz13Dggm0y4A3RpTBJcCBKPVIEA7tn+g
	x4ZMPkpecIIQ9nYmC5q8m8zbuelt8c44LJcwmI52Un6LO3Eeg4DS2RLti6xHuteutaxrQvwj8Bu
	6iZBiQ9Xdrf6ck49Y2g7WNquwSDSv8FEa2erHmpbKKhM7LJHzVC5yNKF7Gh+J1QcImQ0rkWWdnx
	rEwxaURd+Si+7vu6ff7SNOmPacINzzGzY9w6rbqVQS0nKzxa+zOIIvX2D+qUd7nHuub7G727lzi
	1lGE8bSWyhz1fwjdnPVfTxiwHGvupizCSLQ==
X-Received: by 2002:a17:902:dacc:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f03f1a47dbmr417558905ad.28.1796240932811;
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm206137875ad.17.2026.12.02.11.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 19:48:51 +0000
Message-Id: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, "Vineet Gupta"
 <vineet.gupta@linux.dev>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Stat-Signature: zha7knbkg9u9nwfm855qywaib6eifm6f
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4D6764000D
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796240934-132874
X-HE-Meta: U2FsdGVkX1+COnc3oNB88agUgcWgEvF26gky3JfeugQ9OSEIFQpw+Lvzs8huwJFtcgn1Hzdg3ZP5fEeZ3TD2z8x6i1iXxXQT1MGiFgmCirASFj4mP//R3bOwBm50A1m5cC7WTuYJLhtw1/HDfgRNLmoVJLm2AvDUAPfTgqJSAJWWOagcjhXhDVcw7E6pTNiithA3C/IwyqA4e8p284MFZjdGBs4IbYby5wdZ9S0AmWWTV6MadNqyH5YRCNhc+nZmYbY0uDPEVozkPxgRJXpkqDeqbsYhRtRhMSf+Qnu2r49VRNGq1HX5myXx+cFqpd07U9s0OmhGgZYpBgTATyCxq8q1K7dWqMoDky36mAU0KLv5Swy3+CF6Bt7oPt/onhOpMqCUfCSG93dxiwiLoG5UT8D/0bfpnW67ehTjSJ9M7XU59TbciGvB5SKRSltIB9FmTyXGRhb+cg1xZuJ2TRAmHRUH4ButbOBDwQ61B+8J6BUFhmAAXKCdMYVtbJwSzn0hk9ZuVCAgoka/xU/gFDbnfOdSyuyyj977HmAvElGmYXoLuTBnzy0zvxbZKGs9uwgu6o4GObvG8DY8cso5DElMnlU8PkV6jzGoe2QbhDKjMu2NcUn0cwjoWq72hwPKUsjW3v6hFAIj71P3ed2JJmlYs+FKr6C/8izwUXSgXqDQshSFZVqBqJgIbq0D2pECMXr94yS5lzTeMYzDEDB3CrQZhGsq61HYA8luQzNlWmwHnL9tUiU7DE+Cu7bPJ1pe4oEfy/N2aN31QQ0Zj5XaffOaskyFTIM/3OF1BNZlBzoEbt/kVpYS3F6+fK7UvRC6zgF80Nj7js5OBEIXQb8fRhNffTiFtCy4BTihZCiFJ0UXMevpCrTBA23x9xueNtIqjUyQBB4jD1hKkH43hK+5ROx1g4j7uymju4ufs2riCg/tImFYZ1Ou5gC2p3MgM2JmY6gU6skqmsn2hzJovlGv2kY
 94KuPxNC
 Rrpurj4Zkg7IQXaUmDg7o3JeGY9QInoKFt20xNmIgqFBKCNcS63/ePJjD+PmaPGd9Fdu1cQSvSIra3RDsZHAbSxgXbuazv70WkUIMV5Bl+Im04cGz36z5pGIR0+8N9bdZJjc5yul3///qo7Q47KCYlzl7nbUod7gtLwdpXfNsID5BlO2sbSTaWx21ioACfxvKAV0JmlCekw5kmqT0EowcLe6GJrcs6yf19flsNhHrtiMjUd8+69c98V0YzRPbO2EplowvYkyK9Y1pzsggGUfvKYM5pm72ermy3dgo9/ufcOu6R7Ar0b9bzioBO8NDkwt2OWXwKzRsOD0y107v/KbZhfCJ/e/Przi0IdgYGny1zLB7p23z0EGyACXX9QQx+w8WDRku2SMpQAGOMtcUnPwQK+yHQ/S3BS+5GxwDX1u6OWh6fBVchXXTkArujmHJOfgvWOCGdffFGUeVCeehxACWJgLWofk8UziVDa1s+9C1wLGZS3TEK6bAwbiXrelkxL/X86w/eXBOcG7HOoo957WcplbkF40Qgj0DK2neyi52fbyZHHQSUyEJWq9gyadxHhIsXUAHKUE2dRAPu9zDlstUnJDTijK1wwAHpUn8tGNMdhZIVqyubgbWcoJBUE5tZ4MNGNtG7WkfTlQHQFlDVgjwopni8OZLXMJ10Mi0lVwc1w0cDFRB4K9NgZOt8ida6y8r5MA1yyeMWvf7oc1qU2y52Q+e5ynijz5fQCFiLXAnqjaPsxFG5OSTH47vQ5Fk3BoQr1/6so0H5icZZgg0DWqoMTSnwE5KvEnrvnXks4yeRiM/skbchLQ1EA/QtYyVVLH8pPIsJQdy6P03nOyvWnPT7GbYRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>
>> and GCC warns:
>>
>> 	processor.h:232:36: warning: ignoring attributes applied to
>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.

It's a prep for GCC support.

> Sorry, I've been hiding from this patch because I don't understand the
> BTF stuff at all :( Would it be more appropriate for a BPF person to
> handle this?

The BPF side is fine.
It's really GCC behavior. clang does fine as-is.
It's arguable whether it's a gcc bug or correct behavior.
I feel the latter.

> otoh, Chris had a good look at the previous version so that and a few
> weeks of -next exposure is enough.

I think it better fits in Nick's build tree, since it's about GCC
and less about bpf/btf.
But if folks are fine I can take it into bpf-next.

