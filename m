Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7856C606A33F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zw63CLoa
Received: by kanga.kvack.org (Postfix)
	id 853CB6B05CC; Fri, 18 Dec 2026 13:09:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 804CB6B05D1; Fri, 18 Dec 2026 13:09:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71C226B05D3; Fri, 18 Dec 2026 13:09:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F30766B05CC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:09:52 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7CB1F1C3F14
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:52 +0000 (UTC)
X-FDA: 85557892224.23.67354A6
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	by imf16.hostedemail.com (Postfix) with ESMTP id B296D18000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zw63CLoa;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.182 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617390;
	b=W1JUBnZGmDVAaBtS/MbblnogwGGuHzOluXFY5FAcEsUKpHBy7SvtGy37qZiT6vcA28NFa6
	ZGwLHoscDufkeH1nneDYiG5os+wtOh0NtJ5eBiEpbd4RmoSTCR8KG3mxnZ0EkNB0DQcMRQ
	BUFvy6gtX/C6Kxa22MrYv+2XSEeLplA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617390;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
	b=GTigcCq3iaU/KuEHfAfQRtCKM+kt663paki/gNStSumbr8yJQ9BPpQbXCTkRDt7gwjhRcQ
	qwdMpp6ynnUxFn1JicOiOEPbaEl8htN3uqDTu51DTrAxL+qsNuH12H73o/iJZWpKZ8UxuX
	xsJBvniiHe0EjAC1t12lP4UGSPsSp+E=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Zw63CLoa;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.182 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f22a8515eso179420985a.2
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617390; x=1798222190; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=Zw63CLoay4+d5cZPIeu8/Gnt9+z7Kllst2ql2L+CFQtf3NFzmSnHyl/h6ufCjeddeQ
         g6raX0OOCYkGCiVQTtyJQ0w9neUcuWPNPC+o6Q9i/iWY8kJO+O6EMqzMeSY72pJIkWAM
         XiSTMrN2JCvOi1703E9OmrNmQSH4Zb+yPNqb4ZV4DMaI3N/heZqKDWDrEJfSVfxJFxo8
         bWaeFndHwGXdZWeCXBlQc2lvdoHbrrA5kU73pN0kj7952OW9oIyd0hQBUdMifExA5KSO
         Wzi/t2zrVvFkq4/d4aEq9CE0ABraI3yf4mms/Hlz6deZkUhyeTbnXloBEMLySXp4uPcZ
         osqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617390; x=1798222190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=MN34gc3OjRKpx6EeD7bT6XCD7h3xkEmbbjBuY0eAIAwGmaZWpoH5o5w7MUhCBFUJIi
         Pt64ePsVldpF9QRfn41Kbsys6mrQYMpiS9844pdlT0YhiUxsjA4E/xWOBkwo+uQrepmy
         nvyko3FLVy6W3joyFotb/bt8IQcinfg+ZGaBhAeyBw+596LZdc81Xul99/vCoBSZf3al
         O1a/RGd+v9DdthpbHYXjZqy3CUOKO1PhHuredhs5Su+yMYsZi1Hcgcxmhslm2wEwJr6P
         Z8eisYDJlRfHtDYMUMfWxYBUJT4tjdw9j7RIMSwtlY2P5yi5nxc0H4CTjLB2QnzXFjfC
         jWxw==
X-Forwarded-Encrypted: i=1; AL+hErHTsaZRJARlWur4TCWnF8hczrG6gHRCIpkGAasixACDfnZne8c+oJ3ZdWUt3n2CWZ7iCOsRM0F0kA==@kvack.org
X-Gm-Message-State: AB4q+uG5IsmAh6OxLGfi5ZoXnhv2H1lCFp13b2IOWblDWSrC4PHce/mr
	+Rsjf1+yZUsocRdsbpueDQDv/L9bI8FGa5d0K+HnohtkayviDqCWwQkK
X-Gm-Gg: AZFdTZeYwKNCCx1YskSWqqG3++GFH6KbmyqdfuLK154B5wUssjJoMuInRvKSlu2Zw6S
	5hcpffmZsP8Aocnq+Tzol+3SNiiQQFiprn1gfu3puBvEAn5p+7rfqe6qlEmF0hMHhpz7mSeKIw7
	CpG8V/89DQzYeRAKZu16eBtvQ3wGwefcO4hzKvbHvmy3HzMSM3qs43Pb58+epfy3RDvV1GQR0S5
	E+cSjWk27yTlA8IBsnAcg3/rNxy4xQKvJ/ZSoD4xHbSDvhRpApytaukEuICj7OI5y5+egHEZ63D
	g31Qs127iOUn++57J2TvZVuqYlsbtHEe6fo+xsXHlGDxTWcFYMafGM8Bl/I+ey16wVgQnHoKaSv
	9/53YVql59+XWPBruDgN6Y999H6R3baNT3PXk7Py/fc/AQX4c0ix5Sz7DzDWH665skCioxGvahh
	LnnvmmmKYZfbZFUdXzCKl8yPOHjtQAB3bIE6DVuRuVzCp2iq4nc0o5xn5G1cwH4N0DSpDLmE9Q2
	lStLxL+Eh1L2eph44Af22g8SQdNn/ISEDCYNe2JwXAtvaE34kqN96teszkl0iJi6KZUp8qDGPrH
	yGZ+nMuYrQ8xVBou9ssQs62I0MpiWHgX89d0mSRBZRwL0qJx+i/pogBwcxlRhhKiWQKuY9ZjkOk
	k2VW/0nGDa//RKXQicelQZ+BmMTo=
X-Received: by 2002:a05:620a:4142:b0:949:72f0:cc12 with SMTP id af79cd13be357-9504eb60e0amr580403285a.64.1797617389654;
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm588059485a.38.2026.12.18.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets and count
Date: Fri, 18 Dec 2026 21:09:40 +0300
Message-ID: <20261218180946.77-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B296D18000D
X-Stat-Signature: swhyseirsboa1iw8z8pab3fjaq6ghqfo
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797617390-564976
X-HE-Meta: U2FsdGVkX18hQgvDHMmjA02F1W0VssYPe1aKAXMH5bNG+GH58KI3fGfne6oeOeDNCVtlstEU+On+nsalu4rfQNRtXyIIGgzspG708QQRbCLxC1VRBZhQn6i3iUHLWgmQ75YnjfIDyAVDWWDtF4+g+hq0eYfaWPU4ezYdz+MpEWFR7EHQMwiuKluMbs/4HYZ4G9yaiYYszxg3siFakkSPBcIH+XvA1cBYx/7zYVgTrNN4kZ6RlX6d3mn6h1gz9T+LIQn4vzbSOkyBGcuKOnEzr5pgefiidIDPf/6vKZRI9FbaCKaN/BzjeftgxkyCs0EJraRWtkiK+U02HGzSzvblV6SDpoWmKyOKTzDNYYjAcoGnVO1vQSNLzV2KUTRbBKTle6P1WB8kEmnRNa1/ORGfPATf4+KExrG3Y9oYBg4KFEcv6vEcvzu/VXNtOP9U1pRlOaKksXU1T2+r+sqTFCLKucb/0Un6KRLcS2VOBle6T75zSX3ue/OewjhKzOdMd+TWZ35iCM7SzUfmEs5PECU0Jdy155vIIC5Z9mukjkKRn8HRKAoEKDDtpYqnMytQoVyD4PTuWKmSSyYbjp+M5pRahuCNeZhIKj55T2FAFtm10t0FJ/oE65iB9iyiatDwxbKT80PAd0ZRcvaKvFKattq3hgMj5VPQqcbvnFXzKQ5Qbfa9qW33g5BxYSMV7v8LJ8Qc4bYfXqrnVMP11dXz2fr9s1zEhYpwB8E61TFB8vvcu8HZdWw65dH5vqi0ht5NQT0jtr8uOBfbuhyH8COFFYIIxIk/qlSYfh7xpC40j/eXcxd3Lhy1MZRfKl5yriiuRiuU9rA5wk0OrlWYgBALRbjhYA60vYDAXit7m4KBkai9SJxMktkNea05FwbelH+Q6rnOjHNM7sqtJRDDSC5tmKuzo34lnfGeqYsRzqXPMt18e9DLx+peHYLLpK/KsfhEpHUmNnIJVjylBsGIv+vadxq
 1/B/jExv
 KGeO0rSL3s3D7U/gb+Um5BMXTRb7shLWo4PELJuuNhmeJfoOio/QGhgxRgl/eMGJe8CyLwDxTlmyNa17fONH2k2YxeWtTFL/J8yIlUmlzxvUpazgZ4gKKISp1ksPxgtUs7WJAtQBIICbn78mY+0h2maLHlw8ohrA3P0ZhgC60P4KTyImlX0wNKULubJLPR9R2qKcUHZt/q1gDEbc730upwEKCqRgZK69XFaekEqKiIMuA6zL0+YDORVi57fwHkSw2QYp0ZQSF6Rylv3DWqK1VryQlBH/l5zORvpJcM+Lr/APbkVlec0PvtmcYOH2Kpg3p0BLncyEbSEOvnO5FL2uCKgWFLhMbuHhOK5V/zy476NY5tm/Rv+6i/faL935Dj+BcD2pbujK7sK9Kz8nS8SOWa6A/nOUKU4kUbdlL0x+D5z/VUnCaxKdUi81S/N6ln/jpYq5EA7RnVB5jUsm2XbP8KloJZJyRQUjKyQgDSVIpYzBXlVZFsVNuifu+cG8K+IndnmqaGDedXSmAU26NFiOIGrPcXpNV8BAUJq53DPuAKlTSdg4MjMMyHKQmIsDE4Uq0v/Cvr8bs398Z1pKbaSiOqBUe13Jz5o80HCzCdGS7g1pNzFq2jWTQRYsQtYqBO1cl1heIzyAj1xAZdCTikJ4bV1CxX+qoSACPg8+UCGbOU6fVl7O6bPN6UltlPr1iNxeidDcPCzFZIntKZEC7zN+3U9Rtwec9cC3oEEkY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB -
PAGE_SIZE reports a wrong page count.  UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB; ext2 directories can reach
the top of the 32-bit range, and qnx6 stores 64-bit directory sizes on
disk.  Directory loops then terminate early or compute wrong page-local
state.

The helper patches fix the 32-bit page-index-to-byte arithmetic in
ufs_last_byte(), ufs_readdir(), nilfs_last_byte(), nilfs_check_folio(),
ext2_last_byte(), ext2_readdir() and qnx6 last_entry()/qnx6_readdir()
before dir_pages() starts returning the real page count.  Ext2 cannot
persist directories at or above 4 GiB because its on-disk i_size is
32-bit, so one patch also rejects directory growth that would overflow
that field; this also fixes the pre-existing 64-bit wrap.  The ext2
helper patch aligns its page-offset arithmetic with the other
filesystems before the growth limit is enforced.  The final patch fixes
dir_pages() itself.  Keep the six patches together for stable backports
so that the final patch never exposes those shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.  The series applies cleanly on the stated base and
passes checkpatch --strict.  The modified files were built as i386
objects, and dir_pages() was runtime-tested around the 32-bit boundary on
an i386 kernel.  The old expression is correct at 0xfffff000 and starts
returning wrong values at 0xfffff001 (just below 4 GiB): it returns 0 at
the tested sizes 0xfffff400 through 0x100000000 where the fixed helper
returns 1048576, returns 1 instead of 1048577 at 0x100000fff, and at
MAX_LFS_FILESIZE returns 1048575 instead of 4294967295.  No runtime
filesystem tests were run; the filesystem impact described above follows
from code inspection.

Nikolai Dokutovich (6):
  ufs: fix 32-bit truncation of directory page offsets
  nilfs2: fix 32-bit truncation of directory page offset
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 12 +++++++++---
 fs/nilfs2/dir.c         | 10 +++++-----
 fs/qnx6/dir.c           |  9 ++++++---
 fs/ufs/dir.c            |  4 ++--
 include/linux/pagemap.h |  4 ++--
 5 files changed, 24 insertions(+), 15 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0


