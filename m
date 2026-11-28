Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 411B1606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5UGQawn
Received: by kanga.kvack.org (Postfix)
	id 263A76B05C1; Sat, 28 Nov 2026 14:03:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 214316B05C2; Sat, 28 Nov 2026 14:03:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12A9B6B05C3; Sat, 28 Nov 2026 14:03:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E05ED6B05C1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:03:29 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 281411A03D6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:03:29 +0000 (UTC)
X-FDA: 85485451338.14.911B0EC
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5117540009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:03:27 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X5UGQawn;
	spf=pass (imf27.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=evanfengff@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892607;
	b=g1wmag3dcZsD4FLVwukNk2fe+CyUXp2Hwkuz0V6qTgtGE85h9Uo/Yp4AowxEde346vkXyv
	vB+kpWCEnElKCJUrXM8iR2xTE6PczMIIBa5iBQBgqBXr4kYT0BaS9uedokpxbk/BIW7egk
	lQAuYfW9OFL0HMvXht5s+BAu+euws2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892607;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
	b=DsfuJRHV+MCvDXEN/8p3cJqicVOtCMphuz3OEjBxHBlW6dH3H2EDHcHAaENmdWabY/BmFC
	JkBKVB6pPKhS03J7YFX90qy6Zr/tQ3AK33SxUJgOiv986Jk3Ruk8gVnUKbmcaeoNiGYxwP
	OGENLY2lESYu+G+ghEx0LPdTx9vUdxI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X5UGQawn;
	spf=pass (imf27.hostedemail.com: domain of evanfengff@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=evanfengff@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso6500144a91.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795892606; x=1796497406; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
        b=X5UGQawnA4fv9ylJYBbCYjp/YBgBe81mLsfqNN1BS3OttvAE0JEq01AdWEXiKzyrcl
         RFQCCxo3VxSHQykkum9XBddiMJb80xx7rhHnGaO8d9pODe33sbfgYHC4BLxHO1sTgEjA
         TRZ13eifHtFxu6x0JAaRqFsV2b8uLdZox6aUmJmaJ2TNwmPkQo/GYuIXFmg+885dvorJ
         D16PUw3jz43Quf+tZdRAyfuzi7QsO3Tn1iOICwg5F728u3gpMKfFD/71Ve/6QgQCYoYH
         gNL9JuYKNbhZpk/gCZecKhvesvHjQ4fwcT40aYCB5c5XMvLNKdc3n8BM3NBg2IjR34gp
         9k0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892606; x=1796497406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XW2vTnpNQpEF+miED8nsZLy+w3EPfY3fsQezaBe7hac=;
        b=XT3fdw7ml9GWNbH5ALcDH5PNE5Q9VYpg+4wiPecizWB0VlLLEeeNy0j+GmfpcmCBRN
         w7RVccXC4yzXtmMJu2UQtE46BxqAKGNzA0gT01U7vz14m5jMx6UT6Dx7N9fPaikEJBO3
         nlCUccb7q8Bn6z/eQL/j8yEZ9P5iIsoK6CPHkRttnaQ0Q96bKWa2t1XvLoUIMQCusX/a
         TGzw2Cy5xgpAIYhJMiiJHjMptlg72KYHyMFfd0axjeM7vaxDfx19K0ZnyKK7TkcWExj2
         NVouXzEvmZB5vvEHWibYnh5K7G8PBSiVRsO7b4o3+6Uqe2zODyOqWHN15yTAa7PXt9tw
         PP3g==
X-Forwarded-Encrypted: i=1; AL+hErEo3u4h/9Llu2XVl1tp0PtbJjZHjUjpOQtBWK2x3ooukCwQbfw+coGMYN0JJol9WKE/iX70C3kIIg==@kvack.org
X-Gm-Message-State: APuU4Z+mEQofmE3ThNnE79GDorPhDK3QQYXMF6dC1HFFfYh+Xlre1NHU
	E20PpPb4t0XfrmuEi+Fm2yArKnSRODLKoqN9rkI6s5W54HP6xx4M3PBd
X-Gm-Gg: AZFdTZexuU4CvcjxwrxZ+QN/DbCWkf9IhIYwPlxnVwrJA+/JkpT/PDOGP6TaDfAua10
	3qjCbLzenFzrE5Nhu1O6Y0ghuoaCPdjhj8h6xxe8TvaGuQrmYDuRKeq3ESR0t/j4/5oxCTDM4Oz
	cHPef+OjSTO9tAOBtB99U53aqhvEeeB+YZKWj33lzPU2kXKE18u8PNGG/pURpbxiuV3JX78KlWg
	Sy8oI3mJMGhRDEuSjAOhs+fwj/Wbcj8hnJx2b2dAWnIii/85UpRtRiQ3HUqqmafrYiY/UWtwDTH
	PqA9O0w4cqB7KfKYmESD8bR3F4cWHjFItcXkzoftGvId8nOwOnLE4NObAaSdIBRrbCVfuIIFv//
	lkV5wcgn5NQ0pVFDJ4Ud1Zwsu07IbyTwyygA8vo1ZBMkPRGvsEWlDWfNSQecRffu68rO9mZYG0C
	qE8Es/MEg9gdkdQJ+WIrXvJUc/9Pt4Y6Dh4RVr60A8VclOmvmv4/RKUvYBqBmmDd/RswoTQqOPN
	WXdifaGiu1hcQCYF2B66+NWl6mM+0z1D9Sgq+kcJvak0EyL4KgXCRMMx6KJlrscAk6TULETRiMb
	8CGR8mxumq1POQ3KorlwSeF6Ahg1iO71nRZ3aRdeTNqatG8fKc3JvDkGQ2D5KPuE3PSbSgXy3u3
	6H5rbzxkfrG5d+2oqXTjF2C0eJTOM6a6PhBPP5xrezN1Ir0rUTix21/M5BZYhsKwTNNnJ4Pu/SD
	ku/JB/ZRuZ69jb1puNQ4llTe0=
X-Received: by 2002:a17:90b:4ad2:b0:3a4:7730:33dd with SMTP id 98e67ed59e1d1-3b41c99525fmr29215736a91.58.1795892606038;
        Sat, 28 Nov 2026 11:03:26 -0800 (PST)
Received: from localhost.localdomain (206.135.124.34.bc.googleusercontent.com. [34.124.135.206])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm44912571a91.13.2026.11.28.11.03.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:03:25 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Greg Thelen <gthelen@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with mpol=default
Date: Sat, 28 Nov 2026 11:03:02 -0800
Message-Id: <20261128190302.24895-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
References: <20261127230015.30733-1-evanfengff@gmail.com> <20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5117540009
X-Stat-Signature: xaputpndu1wp6idjdnam7d9hkhguesky
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795892607-357581
X-HE-Meta: U2FsdGVkX19ukDtTmTyijTfxeimGg338dUyXCCf6zaNyjK2vAtBSlhimA/GMhFEJGKlhU64Zn4wFkA+pPp1min9PkrwEbU37NRLjIqIAsBR0Te8FFzMI/B/XQh2p1N7zjqZ2XRsZZPOJwujD2watj7KO7FKUU+cjGYtHj+tTD0Ob3PXZial8JOrRXFRCoPuPcJlHuIC1dbSTvuByynKuai/rIA1v0PmvvcbGigZ1o/0PcpsLCkPo1Azf/TMHt89FAOK9ZSaOBQUopkXP/NqX08QO5fxXpECo7+UoC6aluK2/YLAyN0rWGoNIWgJKtIL1VYQeIN+C08vPcf4fKMobqXqSoL/M1jDN5n4fZ7t3dAyZkBxvDC1/dG2f9CW0a0aQcOmAaOo99thPqu5JkHihzzZqatioJUV/iVg9Y4Fm8PFglyRLSUBzLTDFNqO6mQTCgkZiJ0J1miOyIj8wRU8JjC+mQUlz9pJsnUBwNGZYFwX1mJl4GAx6NO53k4Mu+4jLtRyjSVUIdhhp/3DvWoE2OVZMFRFJ4KmzBXVl54TZstIxWt3KhBY7UxIS/atSz6i/jD2EyYWlzCSTQ7HKnlUryL5mksBUnzCp/wo1q2JYvL9naoSvE5j+YnUPVgbJS3We2VeqILFqoeVMzlSZRyhNu5Dhrs4XTbu/MQZJsebMogBYz50cS+mzEl/EvzppseRaokY3/XBMRAGCU3s5QtiDz7ljkLxYvPau7zL7opyTf9rqaci12H/rZjRAot4hXjm5F8BPDGwEtASfwthWF9pXlUq7FGhByTTpJAlc5qKK/xK30SmGRpjCY9K8tPNmM1oiLUTNkmwGf1dxwxytDKxbkQ3otvtZZRrapbVrNIOkqzZleOsLYYhD7rdSwtHDUIxgobsr7ydVuHXNfHnfsTbWtaa2V7XOWDbdNMnYd/rUm751ESKDknfKMWW/8OwTYCaLUySmm+rd+tSZp9ypm7G
 9XDTRfQx
 6Mlwl6k9GUfnhdnqtiRWxyYceXMAWm2wLOq2qEcORiu0S3f3wn971iuQbkrG44ZD9QzrSw9zLVj3aLkJC9n34nyWkwGOf/iM+rJUHZNw0xlp7+zv+jcgNCABDKlaL0qje2zFfdWMTGFNVQwvmGxkOad7TSed9V4hKvqm18CoSujNQRt5Lt0DLhV/snLx5Rv+RB93ctWa52Wj3LfWc0oZjZHqUPU+XIcgc9Do7Fd/OIAtAgCC+gscFZvr/jKmLNNmSfGu7LhfX9/FcUjv/jGOGuJlJgn694wTAPrIo3+Z0/HQcJGm6sK/VZwSgLnDEK2cyjhuVjVgNjVHP2Nwv6xc8Bc8+wzoLTb7vAhz1fnKa7QilM+HoALV7iZHuOMwoBOj8gXVCEhKXgl1IvXLDBi6Wto9Nj7g2q8UTMtGQZB74NkhCGQgpXZ6Y08+R7oTQUqKD84jR/gYgE3v3JA7AOug1IbtjOj4seHRwrzwb7PX3zbUeN7+5T1wVFY/D3XbXhjJIZB5FFgtMrj2iNw/GvTimrNZPmtna2Cij5PzE5uT6fixWK8q0PhSGVZ+Ab2NVcrojelpEr7c6qQQSP567PnZVOqxviIpxj2kEHYhhLH1IGDbuX3LZOTKui8Oiabv+yMGhJ7NhHpx3A3MTRfjE3ca0a0hEg57uXzAHma7J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 16:10:49 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> So aiui, remounting with mpol=default "succeeds", but new file
> policies still get the old mempolicy instead of using the "process
> allocation policy"?

Yes. The remount returns 0, /proc/mounts keeps the old mpol=, and
files created after it are still allocated by the old policy. In a
2-node guest, after mount mpol=interleave:0-1 and remount,mpol=default,
a new 32 MB file was still 16 MB on each node. With the patch it is
all on the node of the writing task.

> hp2:/usr/src/mm> egrep -r "mempolicy|mpol" tools/testing/selftests/mm

I can write a selftest for the tmpfs mpol= option if that is welcome.

Thanks,
Yifan

