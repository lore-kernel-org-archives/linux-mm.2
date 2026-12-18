Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D83C606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNq8KTUE
Received: by kanga.kvack.org (Postfix)
	id 82DF66B0601; Fri, 18 Dec 2026 13:10:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 804636B0603; Fri, 18 Dec 2026 13:10:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71AE46B0604; Fri, 18 Dec 2026 13:10:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D9D96B0601
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:10:16 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6FEB014093A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:11 +0000 (UTC)
X-FDA: 85557893022.28.4ABE5E3
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9C8FC80016
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mNq8KTUE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617409;
	b=ClvGPdlU029nE51E6GQmXEqdU2hxtSvR8NStPZyAKuluGP8YHfB9zsePoUoGL3D88Kvrvj
	lU6xHudG7iad08pxEoat11edEDHm6FRQ0YLv8DN46GVIy/MRbroi6EaNTL1SvLr5OglmRm
	rl+TZDa65CHIKEoj1jurXZ5ox38AMVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=rRcbcyJbAgm92fzBoJlCqFFLXU0W/W0fWedY4ytoQ/4a8+UB4nPveIhewkceSnl+qxzqm7
	0kzprQCm5OMPhKWmEZ0wp/TYWFXrV5VgRVF5wrbyU/hlVBkYPgCB6ISlefQbZlVfeN3Tni
	zYoW/Yv0fL6o0BmVQudmKQepAp5qY9U=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mNq8KTUE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so195212885a.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=mNq8KTUEbDOt0j2yWCWBcJaqIu2YWMZz45XWNkiiFQGYv11XUdBH4as2RVgi5LeXgX
         tfwhbYyGnvZrNz/miIw4hUPA+9MEYL2+dOUW55nOGMSFlWihIZrimBVYcE/1VtjI/BAG
         s/VreuR4qJgVXMFmqkRgtEhHWLQRE14JgFcZI7J9lZULP3qyeGycq+oHlKpSLhDVt31n
         BW5n62/hMZ4VdQxANNga7OyRefJX2hAK5MJos7aSVKazjhUKHK43v4AcEWeO03/MjqY0
         CVyb8KXClXp1pYxeF4y73fKyiDMgkq77J3UVCmZLhvzSoNuZ8No1tel6qJmgnoD8Iynt
         51Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=jsmgQ7tjS9YO50acsHYEqgoLL6liDx/CxwUHMnS4e6n++SqOVrg9DWv51T5xMmKRrc
         XgF7cPMqaCYHmAOh+XZxwSvu8Fw0vEL9RGb9V+qu2PyPL4Kh34k9L2FhEpwLHDw5LhL+
         A6F1PlbnGd82CrfXbZMG3XpaLrK0EA6rgp6MGtM1ohlH1I9K8Pj38DB9jnMXjeUoTIbs
         0yEUtRlhEGNbq1lQ4bVVWyewZTZ8DUx6mxKHS/bvHCRBTyjkZe7WoDfb6gfqurTn6hzS
         NfXu1NGa4AZvvpgvKz4LGkChppndnGN2sB8jRC19F+vCuk2Km/CvatKqr+0T8gEHXQcr
         /yIQ==
X-Forwarded-Encrypted: i=1; AL+hErFTghlpR/zE2OkfLvHzPwG+EhmEOwi/0krSPTPtJyCdUSD/StpUVnlsnif/BHl4FU3Zv9vSnoQ3PQ==@kvack.org
X-Gm-Message-State: AB4q+uHRAVXZeywizYKxTpX6/apWaiQvyR/7RG0ViYN/uPCcsvaQ3O8c
	PTG371b4yIegQb9bTdIN0xXDPFksDTIJMr2dhZLjHDJN0FHJfVojKvvI
X-Gm-Gg: AZFdTZc4aLbJZbwg0mIjtINia2W/qiah1O+nHHJvg97iGa3egL1Fgb5mfmteUrO5ROP
	wySB0FuxrXnWDF5buGWpEtnV3H/U7UBQWQLw57sss8PJOc7VWHrAuGDphwnXSGlQAXooe6aUksm
	EmjEfPHaYXOTi18VkcyOL3PmvHd7Lo4VmANjgbR6zFVvYhMSkaN13VvtDkGkSHuSn4WMvTrgI9E
	SNiiSiGDE2JMTVhZ4KHBP6A8Y241+r5T4LoLIiRU5iLFisBb8KGCqwyk9tRKVN9jSkp/2UaBk0H
	+m/w40a0sFWHCgOUfG5C3pec8hPTMJvVkKdVtC7aIinvf+aFHe6UFpkafrKXXNjCQiHOsBGsU62
	Wctwl++wLKy1GrC0MtBYnfmyoaQmpP+BL4pu1a7ilOamPyuJS1HevkrCs+ajITCdgJUDgNvCtZX
	KaZexjtdn5AAiJDriYe9CAZiCW8ejr79ccfHtSRA5NCDLcuk399uAf65J5KFg7QSAMq79M9Wigj
	qMfEzcJA8reRp24XIQoaoeRCXG9XjFRfxuV3gvRuGyPKb+L9bwNkQGF7kFvyOgmQBGtyq8jP8Pe
	NP9ihmymg9geDN+h69n1UmZlYfT3+l4gE4cM+CVLjc31wtKQxd9W8v6BohC07MhfbuW2Rb+rn1o
	7SudXhkzeSgK327uamXSwhw1iyg==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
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
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9C8FC80016
X-Stat-Signature: gy5bgw6ey4wg4me3qzrpsfh6ok1axgx5
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797617409-530490
X-HE-Meta: U2FsdGVkX186j63f3t19ml5JfWn7muuAArU2fHox4WLuFw+LrWnO+ViOFGYa0m4bhC5i5AX2a9HD8Ih5aXe4Ke+gIbA3yiJEZm9Y70AhR6+ANTCXzTM6T73X92xiYJBSjS1eZR8j7aHRVgOS7qpxZTJdJokiqIA01ucQG9G6vekdRMKwpNmy6Y2AtYfIJEzXeGPwdYETFxMkEPB7Oq68tYGq+Js+coMUNlXwEAsDr+TPzwiVlcyEUAmJ2cSQcADovI9jLg2VuFoHJfJ/qZMUCDw58vVJUHFtz6yfkR/5HRi6wPVsMlbvtvPiJY1ZY35bhF/AnQ2NA8W1Bblcu09noqOFzuUgwXGhLacEJhFoozVIOyYJfj00Pcq9YILATWNlvPCvIdamU8E+XvjUu32QOyros8G+UeiC5FJcI/1BEguupdpyYyMPdIfePshu/LXy7tka9WqaQQjI/1eA7q+UA0OcSSUBMKFdCsANtpqHtJygrKR/G7g1RkEWEIu3OT4Q1jfPTMB2rRLtzgH5iZZkhDnjZTU8lylFgISg++8vahWEnicrw6JnrBIG1Pb1MKbj09qzyQcv50TIzn/lt3F8VdFR/cVDpwEtsznC3A17RuLvB/mEPn1Mwzws2ZjhMu6PdLlaYc9rghGK+LAkUwLJpI91ORf/JoRtxKZfdyoE2N0DEL5OXfOYRpj7Uzd2iTIpjVZwJrEqYu3btuX5jLRsFICmLn9j0nA2u+3CJCdIz244RUdawxWwVcU3NXOFS3XJOG77dPdUtwREZaBAkz1gBNOncxco4PmLcqZVNTILDVNH2zhhroxGUegkXBFkXx0rGvQtXDML2rFuywUCWiQEgcPxPd++4lzicHyKDNjdY4FKkdFJDU28bhJ/psj7BVR0Uv2a618OXRi1mj5JNWtadD0DB42Hx4GcZK+CXLDNYXJ/H+Z3HXSnNMxEo8omJzXtl8Oyvc0V2im7guRazUr
 V+Ps3KYA
 DhGvKTgIgm//KTppNJIv6HEZpSxKOYPnd2j+G0hO/8n2Nk52UPbv4KI5GY9Yu9/3k4zu6E9MUlhCjvIS53aLPxw2T/uFtLC1IizOnyxTLX0zpIiW3EJde+2HHljH20SHYAMXP4iSwnPhaPmYE41/oIl47sW+4jfJ7dbgBh2mC/HO8/5RQji9s70heRKqGKPgmUaexWMfm2N6lwiN9nbWIgWppQXBQocGmy2NU+UoJtVYk/AfXx48jsbWCNSYadW/N85v3l9XJIl5Go2aPwarM+5IEcd2VzV9UJ+NxuadPzNOcdjmtQLQovHLPuclPy0t71zoemYMQypZe0ZTY/2KX1er83Gx5tNKbMEi5kTWpj83Z5jhsMiJ6JzQREMBZOP+HfAuMH3BoBgh92tiRMJXehGxGXKvd9zreme5lZuB7QMpjp14bedc3BAjnoM427Vo7KOOtMI4klvoZjcmy9feHTSDBPDkvp7oh5JhWSR7YZcUnSNhb9i8RQS/i1d/5MUlBAHXpS/Wsh0pmXyRgYl3wOscnM1ofnlvn6grMhM+DCZrRAtLfOa2th5lMfaNnWI/oZyekec+tSe1ZksXTH2NMdPBrLjlJPMJiIVzPdQqmJFpnJdSCRmKi+fnBuNsj2WZce4a8TuMYgkV+9DRh3X1cZfN5ISfoOamnz2085aWAUQsMDtrYsCBZBl5bt4G0m4SSFsFR9m6p3YBVmelnmHxQVD/WG6YGum3nE52Z19Zll3Oq/u6XbNcH/Ub1ofVH4HDSHYKYK0+pFAFpnMAnrynvWDiqfg==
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
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0


