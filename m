Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFC7A606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvepX8AR
Received: by kanga.kvack.org (Postfix)
	id D04B86B05CF; Mon,  7 Dec 2026 22:00:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDBCB6B05D0; Mon,  7 Dec 2026 22:00:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF2B66B05D1; Mon,  7 Dec 2026 22:00:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 741FE6B05CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:00:03 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A53D2120B5D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:00:02 +0000 (UTC)
X-FDA: 85519311444.22.617BD9A
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	by imf13.hostedemail.com (Postfix) with ESMTP id C313020004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:00:00 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RvepX8AR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of akafelixab@gmail.com designates 209.85.222.54 as permitted sender) smtp.mailfrom=akafelixab@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698800;
	b=ZoYdZnbq/xmol9PSKTOhtjiq4X9Rt1Uzg79xuRE6IkxFXm48Mszne41MaEoLnu5XqJ/ivP
	BGDf3CKHe+xiIM0ViTOGT9GB9qWwuuhfJMpGSO9ZOp4ETf7xtFz7vd1IGeaTnIYJ9tnCku
	rBLv4qzblDGQf3/A+i1coSk6fR4SL3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
	b=htQ8TZ3Ya2TPBwd29T/3gV/HjWr7mfYz2FOrxN4km62jyn8GqV37TbMUw7Xk35Uo4rIu+f
	jzT8fhLpbpZPXr8aGkoYtK+wUcSQUsTihWoo+PG8FFCwwiD19EStLVhLNLtypOUArgF24P
	1hafWwLlfKHRylQqfdQi186ce5g+J1w=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=RvepX8AR;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of akafelixab@gmail.com designates 209.85.222.54 as permitted sender) smtp.mailfrom=akafelixab@gmail.com
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso2255153241.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698800; x=1797303600; darn=kvack.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
        b=RvepX8ARSKs7ZxbdV39gUBU55J7kHIZ0CU5xTcOiJoyz5XQP5+2krsb/XN69uGjhEw
         p62ydHUDEyxehuhi4/W5gQ4ubjjX9ZiTtomDPOBcbrdsfoZlVBHTczjcH3KVBHukpFBB
         57Vkabt4kfHIh85ylIxD9rtWTsudOj7g3AW8BjWrHU3Gbt/eMXpIGOf4TaZ6uFRBUwfG
         pDRJEnPOWGsogAaoIODqMx+BDKxBLOVSduxQ7qhfz04w0T+I6QhX5dhZBKchco3hRyjw
         izjzPKpKUUwogJ3+nzH4YSbbbBLkwqOURldMocOSZRHq49dQ9fg6D3L53WUNGC7V/bff
         Bftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698800; x=1797303600;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CfiKsLGVYqNf+TwQKc1eeGFcKZHLWRsTAePxpb/iss=;
        b=EcU5ksT5ZsNtBqMHVm6byZNW0D6eMTZu6A9y+He7GTj4GWOkqKqLyrFCgs6pj0J4jE
         i1bqP3PdnY+xzVFVG8YydAXFVWihApSPAjsX1djel/opkKcOKi2lS4LfVdSskz+gYljg
         JEhVeb587wdh9/qsN0klVh5l+tXD3mR6ATFFdCGIiJ+n7IzXLF/URhLx1BvCCguQyomD
         +Eier8uUbb2kY/BmK4LbVP/6X+c4I6L+HH96QK6Ztrfl4mxYB4Ew+tjdDtrs9g0dCheV
         /Tlh37qjrxWNGCQ0PHQCS9rdR4APiJ4zms2X/jCSgoGV3dRcoVkBdy+Zkgxv3y1gzFpM
         Pl5Q==
X-Forwarded-Encrypted: i=1; AL+hErHBAOcL3vNQlN2YRZnxP6fGSoebdsT8IL3wkmZn1kuHfnE2iwDdMGHy5k+DuQaIcn9CLJPJJp2uwQ==@kvack.org
X-Gm-Message-State: AB4q+uHZKCmVgKW9Wdf81+qNxDk9+HBjxQiYDTjGqkZJrnaJC7U+/9IS
	NmMGzLVZJTtYy4SHrARn5NVK5gDUX5wozWbGNQNDIRvdjacwC4WObNrQ
X-Gm-Gg: AZFdTZf5BuEnLmE9M8yl3COaiTADTdqhbjovIsbQFQNrn2lpKHQ9VrLKJtLYw6KniKD
	xhBsmfCwASG1V8ivL0DjeIBz2et65RS9JBp3mDEBA2LnNHqyfJZzzHKiAJSXTxmlk/51cSph+FW
	/ABFKTTl9SYpdi2YeeZ0Eona7dZ7g/iboMMomGmHaXsMELGJUDrjb7i1k72EF93hY23cfgzHM1y
	A8hP3m0rGWTwmB5FVM+JjskgZKzozMunvKQEfjXw0lssqGBeBlhdlf9lgwlQ7C6fLyhastrETJb
	Hav+bGr7zvKRX5K6EB8wHmlxdRox2SSXH8Ged2M7f/yYAq/e+gf0cKUHvHOAEsyUNQnmVQJPWrn
	FRDvXZjdbtM/2qXK+YA9Csa1xq0fAID9D7Yp3TtSYLaE7JQ5slqs1+N2JVkawLr/dVbPBcs8QpU
	7xe5z5LxTkt4vuCKRN4KIKzw7YYhi3FKVgskigPv9OmWMBu9DVXhYR11I+KZxVLF2XEdQTqD54K
	U9GUKokHU5vb4oCFXwrrANM59eXUZ//VBWvWPTSAKIe+u2hKgUoZ2UMrzZs8x/PWv5RyrSVhnM+
	0w3z5jewMLURGAxA8ndbiSg12pl08bxnhX/ymFF5tTU1WJy/09zPFbnxoq1UH6Ooinsetg+3EI7
	KIjTo
X-Received: by 2002:a67:e706:0:b0:7cc:2f04:a078 with SMTP id ada2fe7eead31-7daec8ac7e2mr11298761137.37.1796698799642;
        Mon, 07 Dec 2026 18:59:59 -0800 (PST)
Received: from smtpclient.apple ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96977ecsm6902481137.4.2026.12.07.18.59.57
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:58 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] ocfs2: use kmemdup() for inode block snapshot
From: Felix Huang <akafelixab@gmail.com>
In-Reply-To: <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
Date: Mon, 7 Dec 2026 21:59:44 -0500
Cc: Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org,
 kernel test robot <lkp@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <366FA8D5-DD5A-4257-B2B6-F31820379D45@gmail.com>
References: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
 <2fb0400e-0b33-4d6c-b117-b8e77574ef59@linux.alibaba.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6c4t7tcd6d741ad5s1frg1zx947huiy4
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C313020004
X-HE-Tag: 1796698800-999675
X-HE-Meta: U2FsdGVkX18pHgtq1cj6OurE88daoaAPyEF3c7xVIs1vBrxmXacnTNVoHNPn+zGHb40lpFPDfxQ2v66D3KKLFKyMRkmcOJ2zXnJibBnsoW+7MNKpeAmSkxS8fTMHbXd8yzgh7gDKJZSuvSHgakwf2c20QMikndRoCl04d5123Pez3GOZC0b+nDuNmx7gTs+X8PB4v7sC414OqPv4mHII5151+3+dZQDRG09u8KfJrSq5qJvKCBjIsgwOHyPzVDXLg2Wzp09auziqhzKHj9qDZgrrGJxDR4Fcz55GzUpZRxfsUG9Pe0igYPdMjCIXJDjasYhEZiNbEckSr5NWwX8W5VbopuqWEp/0NxsT2POoT837VYoYALF+N4suSFp36V3q04xFiwIhPT9nArSPsPp017lyvx9Gjn859Et9wdHrfj7AEABFNXc6RFXfyYTbcyPSULgRuTRgN+goBTKRYIKVAHvCHbd5sAvt5YTJ32Y3v1KO+HZjgUbq0iWxOt+1JkxMvKvxmaY+rDDwPjD3S80U11eW2Vxyddjyd3AqaMLFtSgP/LBAb+N9vbLPuIzD0YtYaEA+uf+xjL1zcN/ZGwtzI4MqQJ1X+S2RL0fj7lw4/OzVfynM5kh2iZpXTvmGpiz/+EBDS/57u08v0IGHMxQTmyekm3Gi8GcFuEX9S3JXt3MnDi9N+txF1Xj3IIsAS5QPD1NecFCeNopkPSw1GNZKoH6vkEN99NXl3W42Ozr/kVjOlHpEIgexYKJGSVYZb6m+BxfrjSR5XpgiThySd+FpyquK9+RgMfA9IzakY3xgzpLbH+ScUYhcEAuuVeMKlyGSf9vvK+64Ayp7LC61U/C3F/d5xiHubb08w+PkYpMXUDrLFcC890Rd/kpHO7SIDEHg7Q/g0HlCCxJzjfW8SXX6azjdYsc+LY4esRY0L+kW8SPyisIyghrfHEy3/Ne0Z3hkuXO5UcrJC++Ep/RHexZ
 FxcCjXVS
 KnbsVoJ3iCqW1ONcpP/uZY3f05wscvzAateYgWYHq+6mUVq0nUrhZyn4HZIXtkH6aDU578P+n3g2IOxbArpyAgVIBe5ee2yDY6X+w9dXSsk28Fbg/stG02H1FHGw5aHJvspwpXyj7ClP2Y5eyGXUaAxF/j2sH9G/yIuyp1Cfx/7CHO+KXrkxkrazXzqU8F/A92/LqiC+awEVWnu1+4F8aQsOBn2uV2noqrJBPhhZ/9wmq/YzpM9rj7jA0Ud1wOWGdnD97C7LKGH8tmLpO5Ezuid0YNv8cDOxmICtKB/qUPWYZR1xpbF4t2FjEfPvJDtGZQ/OMqkKu2z4KVGFxJ+48r0yXwj1DZg0fiB5sAi7qgoOAoTajhDu8LhQyVcJsb4tE3R0vWGAlUtqmWpPMDwmmSVjqDHMky5RStGAkoLghM+F+WL0XHH3nWeObJil/9wELSC2RedsI244HdVyYvnY5csBWF13eSchTS1S7uE/ijcRIVR57mjXbflNy7bxeKsNiHt8ewMEYGQIxwMOFlKvoNjNic07QmVtA319n7bTMchJD0UmTOSYP8lMbnhhgzQnsaahfLK+gNbFtSm29/Uf1L9CBgpafMQXm5MpF3C8vQLWF+QI0Y6Red2BiFFBZCr2k0BbyjQVP5DnhH/UZ6A9cJKfWWJBbxZViDOvSR3gntXjffBCJ+9bUKPW8bQtweDG2GvTAuESgYARTjU9osQrO0hdeuJQ3awR23LIqjhS0MSm1Mz/B/wJxGw/Kfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the pointer. I=E2=80=99ll drop my patch.

Felix

> On Dec 7, 2026, at 9:54=E2=80=AFPM, Joseph Qi =
<joseph.qi@linux.alibaba.com> wrote:
>=20
> This has already been addressed in:
> =
https://lore.kernel.org/ocfs2-devel/20261207110417.733837-1-joseph.qi@linu=
x.alibaba.com/T/#u
>=20
> Thanks,
> Joseph
>=20
> On 12/8/26 10:42 AM, Felix Huang via B4 Relay wrote:
>> From: Felix Huang <akafelixab@gmail.com>
>>=20
>> Replace kmalloc() followed by memcpy() with kmemdup() when =
snapshotting
>> the inode block before filecheck repair.  This simplifies the code
>> without changing the allocation flags, copy size, error handling, or
>> snapshot lifetime.
>>=20
>> No functional changes intended.
>>=20
>> Reported-by: kernel test robot <lkp@intel.com>
>> Closes: =
https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.co=
m/
>> Signed-off-by: Felix Huang <akafelixab@gmail.com>
>> ---
>> Cleanup for a Coccinelle warning reported by the kernel test robot
>> against akpm-mm mm-nonmm-unstable (the commit id in the report,
>> 6a1a4080bd91, no longer exists after a rebase).  This patch is based =
on
>> the branch as of d69357a7d8dc.
>>=20
>> Build tested with CONFIG_OCFS2_FS=3Dm and =3Dy.
>> ---
>> fs/ocfs2/inode.c | 3 +--
>> 1 file changed, 1 insertion(+), 2 deletions(-)
>>=20
>> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
>> index =
bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc=
5d924175 100644
>> --- a/fs/ocfs2/inode.c
>> +++ b/fs/ocfs2/inode.c
>> @@ -2291,10 +2291,9 @@ static int =
ocfs2_filecheck_repair_inode_block(struct super_block *sb,
>> 	 * taken afterwards would record that stray flip rather than =
what was
>> 	 * read from disk.  A field by field undo would not restore it =
either.
>> 	 */
>> -	orig =3D kmalloc(sb->s_blocksize, GFP_NOFS);
>> +	orig =3D kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
>> 	if (!orig)
>> 		return -OCFS2_FILECHECK_ERR_FAILED;
>> -	memcpy(orig, bh->b_data, sb->s_blocksize);
>>=20
>> 	rc =3D ocfs2_filecheck_validate_inode_block(sb, bh);
>> 	if (!rc)
>>=20
>> ---
>> base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
>> change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa
>>=20
>> Best regards,
>=20


