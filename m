Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 795F6606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHyKsbA8
Received: by kanga.kvack.org (Postfix)
	id 62F696B05BD; Wed, 23 Dec 2026 17:51:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 607946B05BE; Wed, 23 Dec 2026 17:51:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F5B86B05BF; Wed, 23 Dec 2026 17:51:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 29DAA6B05BD
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9B35BA09A3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:53 +0000 (UTC)
X-FDA: 85576746906.26.85C7E45
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id C0EB1100016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IHyKsbA8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066311;
	b=ZyWcLbnaToNOh8noL4ZOUditHv9XruUzFYCvyHkhhRyHsLTk1H5EdJGsAjFaHmsIIyheF2
	8CG3g0Cj6ut9uSSXOoWYsGoqc4m9yFxsfzO0twiSNwAAWBCEHdpu9LN+4Skcn4t7f5PuzH
	wp1s5TwGO3sJJYJCDJRvSpLHIfZHJzc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
	b=3jKOtzKGj80RfC8OGHlXPAJCmU7jHgkgvS0BmDtbcZDASDeb5WEqeJb4RcAD+vJYWUUd1N
	RO4dOqUEJHW2rpSMZGL7YeA74Bo8PSmE+6RsmRVnXeiEGyZIIzyX1z4tUJq/ZBiIEliOHK
	V1mWF0AsA3VlnnRD00U7+QbOktJ7PCQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IHyKsbA8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56078cd1033so30979611cf.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066311; x=1798671111; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=IHyKsbA8xVvLHG8oavl+tHItmf60/ReAMf6eD3lIZ8h98Eo8BpkyWGNCLPcJJWi4+N
         5dhI+jWVKB5oxbstEMtyZR/3znCxgedlBhdasVl9JjnTHOCcmdj7BOUaNGL3aPSdKyZp
         iZHPOwAy7R57Gx3oc0V8ZxQ7/dojGu4Z22IcmoCi9CXFJ7YkKypG8jaKKPsqzslEgVuq
         XJwD3rT4D8uDmjKqpSWN8PhAVc4Tkr/NPQzZzG3mS2JJ7a2+Z1gNadr5KrrhJ5j5taHy
         qNUiQCeOc3fgo9pamPpOIq9Wo7gJg1ecTvfXmGz5LQZVv149Cmr2DT0yzWlBCjiVAT0c
         Vb+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066311; x=1798671111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=Og6HU9lgjQ2mUvMbnC+kc6v8jMoh0rJ1cNzJ84p1AhxZK3No0u+NILLUhJZuyNE4CE
         xiplMYVnAaGTG4cVcbSf/vg2vQOhjdlEaa8PhuPRWyBOZPtXddot+/oP2cVW8fPEidv1
         1rLGoykrywb/JjiCODm3NETsJvb3yYUutTJGJnDNhAYKDbFi6dKMv1XPr/T//0VXwubc
         liBaBY8xt3dRZUo1bjAkO7EsoCxirUFR/U93gNmAPGOtnNiiuFNk22XO4QzR1QuZoMS/
         CdLahZ1eSofS4o9A+Shid3GspCWH91Bk90G90UOmjGIc4Z1hI/JSTB8EHryLpt+o9jZz
         nxUQ==
X-Forwarded-Encrypted: i=1; AL+hErEEWJ6iWEx9cqnjevqh+bIsX/wYwYW87sS3/MnwR8Jtc9gZsx63NHZdno4LSrR0AGRPUX/2nERbNA==@kvack.org
X-Gm-Message-State: AB4q+uEQUBLGtu66yrG9K40UUvwkgUby+zUsuVaUmgkq8XCsZplAJgKX
	vJRF9s2beR+nHEvvW7453uV1ye17mDhVc4uZt2lt9CuEKjkleDN4u0LH
X-Gm-Gg: AZFdTZeUVWQHvarVBYLwl9G4hzzLP8BEy6y9NTVOl4CFBfWw+ru2pdIEJl7BtavUQuO
	Pdy1t9nMXij7oBAXrFdFxxyyBAE7Bl6DJp0KDwtywz9hz3+4FdPOIfPnZ5cBOuoRKGk6krkjDMp
	Uig8nFRggAdefsMIaeR9rdDvd1lvWL3r9LAdnJ+nfnn2/6Q56M66zanr2SuF4kanLHPLqzM49RB
	tVSc83mXKTY8nvc+Ioci4zFMPwPGeDodVAkYg3n5daAlJp+WBrlPvPeMdbnqiCTT16d5aZCYMLE
	SvaaZ/8LrkidjZ6frVW+OFNEYuDPlYLkRWV88oQ/0AaqRFMiEI/nICKhfDwKREjpL/lpQUCwE6N
	eoYVlLa2K9iRW0GSmU7QW+8I7WrFT5nbOCakm87PILChDvbwXAS7kBY5xEUefKHxrCiCaXbBwT7
	2u0ldw5KKkx0FYAxG48VIhS06zryw9WpgBwjDA1TvKwrk9Uvp36P0X/o/+nWjZPqf+e3Y+HT/7r
	bZwnkJzcvu+JpPCtpCMXiFt0afTriqwaXDufI2DS760yrz2iAu/YNplNhPWuwmDL1i7YDjVm1I4
	Xw7nv/mifDerP2JuRFBvYUnoE3LvNdwttejeaMMMMLk53ITBzQpeNTkq35QQ6MV270flJVJUS6J
	gAb0f6Uk8S/QxQoh5ScJpPeXv7FmWhGbi68ktydVzQpHOocx2
X-Received: by 2002:a05:620a:44c7:b0:953:2649:e4b9 with SMTP id af79cd13be357-95627c1e89cmr1333727385a.10.1798066310964;
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1184391485a.8.2026.12.23.14.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 10/10] fs: fix 32-bit truncation of directory page count
Date: Thu, 24 Dec 2026 01:51:21 +0300
Message-ID: <20261223225121.304-11-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rubndam71xcngit3rt44hii3f7gqgqyx
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C0EB1100016
X-HE-Tag: 1798066311-312315
X-HE-Meta: U2FsdGVkX19q+hryVJZ+lYBajPmJE6q0T/V8QPQREPfpZ6CEwuVq0+GMVOJ7Wgb1C42Ctb1NvNnAIF+OJmJMTTPLzAinNZpxpH8kjrzEJ0ATtRWhvFWZRYSU+wtdi0GPE++JyGPiHuIqewsLvs0dRd+dJXfYl88tNUxYLBhtUUKtrh6dViv6YR0Ct3DFJklp/QRlhB9Q+Fj4RYrwD/DbcNnSy/XY8r1WZ3ISQ/xgTYWVf+M+kErjsDJQ+y3NwJZ2JDN8vPKOeqprB5gHVIVtOH50WJY9VqKHLysPg0dD4u2gOE7fSbS6G86+Qu9h/+A9QB4qlcPZvWTwXDmrHXpANNP+VJr3S1o2Uo9mf3Cy30XvaP3MfH1zzTbRWvl4eg/Vdjs8T0QkX9ku3gCNtv+ksC3DI+b1Wd40pWWlYy3wJu232o3lEfNYN5NcH3yG0S9z1QpQYdbdaA58V/vAULJnwOt4pKE+DG6EqXfRKFEwzYaRrN4C5Bfpojit8jBqt7pl5uXff7Sfgvb0bu6Facu4kWx6PdxwtxYtRI5PPBRYM0h9KMYkaJ7I3C13qINqrWNp3u+6DsbnVWqyu/W6e/dF/A25cEeuOFJ/hhCOlvOd2b7ysoj6WiViw92tAt+B/RVLoed/Pi1Sep+z5tc0IJsOZoRNwfRYT2F/Yzdm6QuH0FjeP8yO/DdBiIokIIXTuYkQQ0Z3MSec5aVJbkTh1po7zpjAeXlO03E4srDZpxj3Hy5mMPFNpLk9ILfN9qIYjQHKCS9PKBErdMQ4m48Wl2KSflXOsz9oV8V2d+66dbwUWC2UT7Eqkf7w0/J4Vm94PitkpCfKoMTCkEQCvLqSwui3TAYyaBz47dhFn/SLQa2bpFqVbVni0qx9aHYAuMQO4fU26R70Lfp57FDHm/EhDntQls3z/ESbb73cpB6OsPhakn7eB676DEqWEMWiIsTEcFdr1MzTqRvEiTmFCa70wzy
 oFTrQBci
 51vBpjTkAvCV4VV0rK0LK+9vkDt33uMjde/6g7gkO4K0aFJXZyuCbc6fAEk0Job0mmQwKhQe7vhsAoN4WKmR6oUWeBbD4M/ktT40nIzdfIoTYyiDa2PiUbkOqKeH42va2+SsLXWwbZJSvGcuS+DaG75v8GjX5beoY3OvwKPs2ldTqS8sM/WJ5ZMt+nFNFe0R1whsx4dDC4u+iImHn8hfNNVKXCC2IwkFHamsi+LJumQE7xMZkyJ14fsfmGoqoZcgvejUai3RNohotv8SInqNbxOJPm3JFkEe71lXcyUfk6baMH7KZHe5SNwjU8xsMYOgAHcRvHeFBbtGXsBYAeF2eX+8E5qUqLHc91cy6V/d9ls7MQExIgUB0quudaI/w/XBgF0RlMXhIB7mxA8n0kkKoUt/7PXRFIGfkwpSpkTgeEV+JlwDJam0VvHoSxYdvGsNObdvTN5OoFMtR/gQF+GAcW/YTQEwuHssJEFeTWodFQXCy27h/dQTt2jXSDdQ54aoTRFb1RW3tIP2DmI77LgwgPqHmeiHuSGycy8rBCMKMAO1JMzGXYal+V47IIPRliaOoohCTw/6otF0T44Oqh/jxCyCP7QlXESe7JeKoNeMcOR0DeV5NaVSPSKlKDnTVQZVvYcwHW9XyNIkagUSML0RQsdRnJ6MDB0SpA4DnZ3cTOFUmdxe4aUwQK9fc+xixkM1+yzLuAFhfmlDWEi9con6AYQYPeTpB/RQM9SmYiJVQ9Vxh0QL13NNc46ztvx0dHDGx2u3Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), make minix use a 64-bit readdir
position, and reject directory growth past the on-disk or s_maxbytes
limits in ext2, ufs, nilfs2 and minix, so that those paths are correct end
to end when dir_pages() starts returning the real page count.  The fixes
in the preceding patches are prerequisites for this change.

Use DIV_ROUND_UP_POW2() on one i_size_read() snapshot so the arithmetic
is 64-bit and overflow-safe, the numerator is evaluated only once, and
32-bit SMP does not see a torn i_size load.  Return zero for a
non-positive size so a corrupt negative directory size cannot turn into
a huge page count.  Include <linux/math.h> directly for
DIV_ROUND_UP_POW2().

Do not send this patch to stable on its own: the arithmetic fixes and
growth limits in the preceding patches are prerequisites, and the four
growth-limit patches intentionally carry no stable tag.  Queue a
coordinated backport of the series after it lands.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..57a783b2519c 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1580,8 +1581,11 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	loff_t size = i_size_read(inode);
+
+	if (size <= 0)
+		return 0;
+	return (unsigned long)DIV_ROUND_UP_POW2(size, PAGE_SIZE);
 }
 
 /**
-- 
2.43.0


