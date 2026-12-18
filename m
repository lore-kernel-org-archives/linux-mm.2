Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48606606A686
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeGLhwLL
Received: by kanga.kvack.org (Postfix)
	id C496A6B0618; Fri, 18 Dec 2026 13:09:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD5656B061A; Fri, 18 Dec 2026 13:09:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9CD76B061B; Fri, 18 Dec 2026 13:09:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 628B86B0618
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:09:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CE88516085C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:58 +0000 (UTC)
X-FDA: 85557892476.12.02F0B9B
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf25.hostedemail.com (Postfix) with ESMTP id E191BA0018
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:56 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oeGLhwLL;
	spf=pass (imf25.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617397;
	b=n/uqrMfoji996nU83LOPV2wR2AADNbOIJAendiQEsreWoHmeRo3o06DyXvVKhFWQw0VPhi
	k8qQoMGE6LfOXlHAYsBjk/dlBLiXqtsBMGFPAoe6qozczxz0Yy4nZq6Vb1zfejs9nPnFbP
	1utKIDmnUy7d3pzhECxsUa3vTlMZqOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617397;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=Wvb+r7thWOIdYyQHKhCW0UKst6R7kzKtQs1uR0xrXZRQETRyNOEkeRne1A8houIWSWXIIA
	dGxGo1lN9bdfWTG+eguQQnC6uk63uAmDhycV04bofsW06OKGUeC+AzCwnMAZ4YxIM/xUWq
	ggHVrSO5r9lnDhXtx2MbGDjRGzwlPLU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oeGLhwLL;
	spf=pass (imf25.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-930c0f9c1b1so294140785a.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=oeGLhwLLc3mHcSi5hqXmXHc6qiyVraC5kxfex3BnOU9C7vVueftKG4RwNFfmo3K1B7
         04EagmSrBJr0UJDfMgwx/64Cg61ja4PtNX6qnqCRpFUWG3zt3rSj56ix9Os7tUPVuwsy
         jrXCd23ozKBgYE9tdMbxmSHDMJ+VinW7Du/asIrK7VVhDt4GGK1/cIzgiHXcqTR/EunB
         2N3Ncx1nS720DyyrP5u6r3j4PsfHuuKHQx2dTWv/U00+JovudWGFDGZSJOCA5AOt3W9d
         7+zMf/nAJzihnMyhfcKvtxexsnaZgY0n+0K85l0okQXHUw50HjZP0teAu3D2Wwn58qE5
         FTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=bb66MyH1fw2Zx+B5IEZ9tE2CE4XMPpTPZG8ECSJMR8iyevIzxK4kzOw61PlYATPZMW
         Us2ge3pBzvIVZJkrW0YqX0EXOD9tUjnv3X/C63+Qd1+CjlIMoW9816y+hGvhwsWLAFQN
         pqXzLJR4RoTFHePLs5p8Xt24sRajvnw+Es75s193k6D8NPVKpljRHBu8DUhGLaFrCJFN
         qkxtIiM18toDHXPXAyFI7L9KLl/woWd+fEhmvbJ3fOVjNTPFnLjZTaYUke9nXFiR2yQ6
         7SilpLZV5cAbn2AEpwOMmB/psww1AHIC7uMpSG8HWFbK1LOgxgiSxH85UDCbXi6Buj5k
         xmcg==
X-Forwarded-Encrypted: i=1; AL+hErH7OQCIAaauue5UU5IY0LiKnhM7hgz2V2sPMuonPCD9NlhLxHPXnLQig3pHo3VHRJD38cuDSEsLKA==@kvack.org
X-Gm-Message-State: AB4q+uENPlcnunnvIG+n9LZa2ww6RGJSX+uJR3ocqYKsekNdXozyYPg7
	lwz5N9IDYhxEn5CRCLZyrq+JQVsjMg0yKDwsajIEFfieiT/MeoEL1cHI
X-Gm-Gg: AZFdTZffYUkvAS3Y2i7Kxd6tZuhuwoEuBc8fsSMIFQ/JW5DGcb5DjBaKVSkn9W4P+JD
	x9nYtElffmBtGW+ZCUCwt6j+6dKNUqLw303btTpJNvkRYgerLPw1RRreaIImvmjWpyJorhS9B1R
	5zCbu8CIMbNU/AosMdxwRJzslpaIjLYsg4+p98zfiZFEp8Nr0wFqZlLBBs6UqyhIiOjyaWA9rP+
	gfNEWl0OEQ6NSI3W8ifQjvz+wlXJ9QVHYS9IR4teESZZ6bsALtZzc3ICHtpTSahgb3lEqNMCTXS
	v+seZz2W3RP0HTcWXoIadup4SJBe7CiohR1uH10BdpV7Vjnb2lWWHJNpk6rXoW1COZzS1vEGQzZ
	N6+njE/sKWbi1svkvjZPJ/xRlD+DHjq6LVTaSs3fMStNF0A35YhFyTljKUT8XI1SVoHbDAokNiD
	I4O3SSQ/Bg36M0wSwVBRQXpkN3Ha/b1oGAZHDhtOGypMMhTE+EQ+k+XmPxKoo9qMRZaedsYImR4
	CrNcfgpSOnC9jEzOZaJju5VFoVhbkq0/61nEZGSNZAOIgz0Xq6jUEh2v90achw2CIn0M3Sr0W05
	loAPzWoygkTbGQ+LTKRizxxrR3QmVMJ81/6bonjIZVJKHg8+n4NN/DJZYEpMFFiv8N48Enelf8p
	WDuPH6q7TiyG5tk+8GCuOUwn/qQ==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E191BA0018
X-Rspam-User:
X-Stat-Signature: euk9p8j8agybb9z171rmm4yrhf3p6x7o
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797617396-903027
X-HE-Meta: U2FsdGVkX19H4plZOYCrux3KYxRghBrFd/1WknuSVBlAURJhrGrMlvYSjU7JpnobmkaLbQ5gOv/DWnLlkPg3gjUzN5NdZzA6528Y18/Xp1tzS+gaeBGQcGrOI6hQWutTlAGy4HyhHBb6wdmNG6yPE6D2BtRSW3Up/B6PNXZkUsVOwPuQOCguUuohER9vZaMf/cJZ89cvmRT7kDJNSNfJH7PB9ZTRart0PyY1WdyBsqBAjta/8dHVNccW5meBB2AGYk8vOhDDvmBRDU/hxgCuWg/0s2syV01GsrwlFltypUNNtkr3FpCeOkQQGQLayNcQpagmQ+iwwLfd+heqToer6MHPrywABS7wc+gBj7n8erDRuhuc849lMMQ7Xw8/nNErv3diOc+w5HFr/eaB8qMkMOU4fm/jfsGXpq+odQjYGb8Y1TVHhoQ41mKviCx0/PgphWJNPgP3qhalI+YSVbso32vFdZ8+Tby2mZCjrYFvQA6KPZeW1toslpzQIib8pAPaPA6Q5gTrkMlQdzKI+1PgUr+vCX7lpb0GcK5Qs73Koo+iOLeG/QJ9Tz+GGp3DRuq5pj6OVQJZs9uziF3hPMTy6a9BJiYUM7GI9qsX6I9xzZJZ5U62VqtYXLgI6GSOwVmbYWHXASVTSkGYexMBlw1H6gimrp36yTUUWeWu8Ufylz+vyDujHlTtWTCWDv94m4wSaWh1JrPqo+s6XFXu6p4C1MbYWNVy1/0qtsaurYXK0k1SzHHFi+cc7KFVSQ4jiCe1Qr+zs7IC92P4WG/yPdwOwMN/rQePMP7Pe9jqvqzjkqVuf0jVB4dfHtBsrmXM3TOwJX/dUpJ0/TmdTTfA46sEV49jWoPbMjbdrAGwuDuFicUY9orLq+A9nlBkNwodJxni0E/7I9MU3+yTePqSADCTLDqym0GIrH7bJBYHxBDDHIGbZ0fiz3Dm0eeAnopiTGqNRGqTxfEN3U7JCfJvtvV
 IC2sCm4o
 fxlmHX6vWMpTnCcrHEKM1u/KxbaFrX+55d3NDLitPYBygz9h03TwwB46W/NPSUDMicAsIqH6nYj+cS+yO+UH5fwLmkhTtkDZ6LU0ZsdS7Jkn6lLYIDMlIexil7NxDeDTeWBK1zqpm87+y+Oanp4HCGI1rkyMo4E7R40mYhgd2aET3ZO8rOcFGGqaayL64ez/VnaAOGmcPZp7Z08717HzLHY1Rv5ebZAVzOqD869sOqwDtphusImCNw2XR82yzQzN4gDg4R1qIA1omuIw+nBFFotUYueNZqNuOZsDBy77Dr9PS9Mty8tqo6CcQPcrns9Xs5ZV9d2HujAiWSdVCSFDlv8/ceeNRu66znK0lmDuN2bUgu/OhXZa/PtBUIukV7GeBRWlRRiNpCNwxpsCQmiDkCl8OoWTYTgPMlAeDuLJC5F0/nAB4aR2ebqvKsdpEmpTQfdiEWvVBzolE4+EUW6CutnubFsGblGH1N85dxs9GdB+6TCAQwrhKcHMRLNMwRvjXL8nv+Yxm8gVgWb5gGUgQ3PN2CyCZ9zqOEqzRysF9RDVAqRj868R7iK5xjRC02375zQMXERyHZJ0rXAKIFujycuKWSGkNxJ3gc5tZO4r3qgAigBJL6PxrdxPZslp+zzPtVixYOLaYmkTLsJCBC6kMSVx/pMNNwdaUJbvLezvO2prwILgcAI4HDo6lKcCwt/QJyVTVY5QVpepN6EmwMyjXF55k8+txTQxcG3OPG/u1lHl6zkJaypSuW1HzGogtgY3pOuZQQi8dTJ/gjKvx59x33YexgQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0


