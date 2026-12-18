Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33A96606A680
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEn/oKvp
Received: by kanga.kvack.org (Postfix)
	id 2ADCA6B0617; Fri, 18 Dec 2026 13:09:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2378F6B0618; Fri, 18 Dec 2026 13:09:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 127306B0619; Fri, 18 Dec 2026 13:09:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3A9D6B0617
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:09:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 57FB1140933
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:55 +0000 (UTC)
X-FDA: 85557892350.23.9AE736C
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8BA6BA001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:09:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yEn/oKvp";
	spf=pass (imf15.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617393;
	b=WNyGcJSnXPgGm+wqF9cn8qsPT0eXqTRKDOvCCMe38AitdEooTly2eHn4TyCuGzO4L8I9RS
	qUEIGQFdbtpcxAO1E5NeGQqKCqA/VaRxjvV1QGUE1hZ6EfQK4ZVn90piNoOiycZoYhHNAL
	r4ZMi4fnUldCXZoliNGqQoa93FOybyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
	b=jJlQjUCcs8Ma0pvD0+RX0yVaub+AKOb9lH4uBf5rzLt/cZK8opkhIN2NUPnr6Si5KQHxln
	i9LppJCiArXBDqelNzwe0WP/7LRYjm0Y1RHL5tRHvSww6Azo9WsT0nTQPEG5RWf4xieKNG
	dHB8chaK1UYBI5+F4HoEwQKN4iaUkww=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yEn/oKvp";
	spf=pass (imf15.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9243d1d479dso18248156d6.2
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617393; x=1798222193; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=yEn/oKvpMh1ZIVV+uLLTDjGanyitfzr+fXDR9Mb1s0IW36eCV5xcuABNX06q4cghy+
         cTn4YkkLf+FV7+RqFfFUFChgCPl9ZGYglavNR5qIW8zDv5GrhBijpcMwGHNbChX8ergy
         1yhBY2CFLTrRwlGT+0ZKSCxU/Oj3sQ6YqqN6yH3oqnSgBPgTShiOPfdK9Qdnih73+FZM
         rFz/WDX/mERSnrFt0LglI1bme2xWKk22zgzY1bB0VEUUZOyErdaagpihTmt1JmKEDUXc
         qrMmRdfPWpZ7ntQf3An1+A2KcCKRoz+UH5+IOxINsN7WjWsCufrszlRM0VQuAVV/cHqo
         0hQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617393; x=1798222193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=Etw9gOZwO6vN+/0OD1jg/sjPnjUWTDrU7WFPO9Ba1ButrLQwem+71uz10glPdYP72I
         o67+QFXuvHWbl1a76vNa73sSVDz9KmCXfVD5xqIC4DiqSYo4ShwJz5fdi4PmYhkmUDqW
         bv3sqZq4CJOCQO+nZIl54tJiCsVxS7KPjQppoWXLGXarfJG67+yAh95aUHF9v32vZJSs
         gg7tcZ+q9M+VrCUSjfEFuxqASS+Syy/FN98V8KwmNA/FH7+Xodte5ZwyvuNXx7hj8GbJ
         oteqfvaRMajyHh6U58BIJVTQ2EAhfRaOEB8QXxZxkqygUR1ijv2dppVclNZi8/Db9uLj
         vQ3w==
X-Forwarded-Encrypted: i=1; AL+hErGjj81tv1MNppt91bdAp5UNZC3WE98B4jdBFbDySg3F9Iky3JBzLMU45iOzzwYww00tqYn7aquk4A==@kvack.org
X-Gm-Message-State: AB4q+uGbAS3T8x0Qyz3ycoADk8V9zrD6TKfIMm1KmeHiDhR6CKR3LLCu
	xDRpsiumS9y4mIJnqrGVVq4fhh1yBX71Fz+tPpYkVqQ86H61EI3P0it2
X-Gm-Gg: AZFdTZfDsUxPQNiq5p2SuFQPtwZ8sFzVkO+WJeKpYbMzsTh9m0XRYhtQ24ZWXqkpahX
	k1A4NnrNsrAYRPU79dQwjjCay0q9Q9SEsjP6l937BT6ZFT+1SdGsJERehvobNrQPFY0R3Ca8w2o
	hnZDsoQTuJ17l0V6pmXTdEF9Rot9IHsn88pEZ3AUv8Csg3Scpij7YIBut21oZyM6RTeqhP6Nsto
	hKpiCWLckrSeYjLgdX9vTm/bdn21vm0xIJouEjc79M+57B5qrRjpziQGIhnT4jDztMBH3A9T1Ya
	HK8JfrCr7Kp6tsY4vXuPVvXR0MYkG9F8RTP4MnR31t0Rv/3xevoAUP7joDoHkIGD3qQGM99wskv
	5qCV2cGXnbJJ+61VutmI1pyanmJchY/gifegCMOH+1GYjqcI+/zJbPZOSbJoFUJbW3RqzjxV57u
	f9oTIU2lNacWoVcux0YPawMzhjehjKpRkUZSVkDC9izvU9CB3T6GQphfXEOtC5gfDrG7PTaQZp+
	//6hR5worSOqy54OkcXnm/9H5CW29IH9Y71ryuaX8Sq+oxI+puKfS1UHH/IiyTCrkyzSzUxPxzq
	yIoXC4V8gWLHLrB0DMo5jMWPI8nVgUzr5f9h2n8SKLeArDrn2BHh5jJQzoaARlIPFq4gEIzByJV
	LVf8CjEygjXoRYG5W5KmZCIabrfaNiILKbxBmm3ZGns2PXww=
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-924534d1f99mr121424136d6.55.1797617392667;
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm74482576d6.40.2026.12.18.10.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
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
Subject: [PATCH 1/6] ufs: fix 32-bit truncation of directory page offsets
Date: Fri, 18 Dec 2026 21:09:41 +0300
Message-ID: <20261218180946.77-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8BA6BA001C
X-Stat-Signature: hz194qi8h7r6wz5ankjbf1ucfpd9tgx1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797617393-239817
X-HE-Meta: U2FsdGVkX1+K6EJ0QcRaHxgdyeBmgd0LWKVyyXG7JTkNnvctuANwu7ssUh2MsMoRk/ZlmuNFIdk+m4PkMki1se+sAoWlGRL46Yloumth90xReIFuyzObCQxPRTm+KPWWh9fIlSFEvqdCAwLKZBkZcHrOEpznjWft3qEEojDKG85gOsq8dVvqjRVybdjlUaO1yWQL6IqH7zcjg1Za+O/QHetLeweefydZzhtvEiBWzyXj5X+xaR/XISU0jRPkTzQF+HhrdibE/GwlHsNl/Mvm9DgBuv0sTNQv/L5RgiS5pLpCQEh/ZBDecVR2S0YLC0dVEJULwFNi8mX4gktThborlGR9pNr9gCJ7u9x9OXRbe4eGCtOI2u3X1ay0PVWIuHG9YMjmQdH4HRrIUIVXMXOfU56xH09fkGUfkEWKUSCRhwI/SXvtYbeBnbNv76Qdd3TWhg1lRAzEmnbP8PvGdU9IopoK/cOJ6ZS5XB0lDpDFRwJh/+09GKlBUyVsPA9vptCojTnq8bYzNEUubZiB8HVnGQtXznq83DeRXrgPuGjkG0C+b5r+nW+1Jxk1NseAeHs34FjmgG3w4Gb3yGeqEaf02pU2G400OmkR1z/uT4lNA9o7x3y8aWkJoyrRZ1QBNj57PChWrygppOfkg0DyW7yju4awXKm973e+mp9mxaO0EGVMlic7Bgu/Ryzq9PK4XwKzCM8rx2aeOPNOz8DjBsST28w8Q8yJIjZqn/81HAiMg6KWIsZCwzF1DgeerAYJy/TvVPovSJF6kbI/Q3DnQLIbvVW4mmDIgiGARi3Wr/oIc6ZyP3Yim0A+z14wP3yx4zBT1dw0zY0bPac/EGy2UKaTzPi6cneUAHj+SufluKlX0Id1OGY1eK53LEGT6NruKh+slbbWZaprZRoIzGmY+J6yqgTyresb/DOJnvEIQp5WhuGDw8TMJuTBLgtJVBOkoFx5eNDy4beZ/W/VR52Ea39
 2XgJVJJl
 OErijJD9x9+67VVkFJ9Q5nvmrMlMnsaGF8gMEFtla314slHJkp8Q4iXvAZddCQJ2TS+A5LDiq3cDNPL6N9OAKHo2abAe7NJd0kJfctZ8tC8V1rlRtPca0tXJnEbL54+Wn4ySVvqu96RZrMbqq06KT00iJG5wlx7O8XTjH/JM08Q6icZu3Ho3lJ8DZH9AlURdG45sJDVQ9HDKBg88hr3TinMNXPa+Dr8Arzf+RJH2xFItAtAA6ynWprW8oMVc2x+NwTmzteCDU4z6z2pTKy+kToipa/nsFILgUCV9x0NIuaDFFnRhWYRZYDLXUjlP41Bn2rOZ36hKvinJepRbZh+7OVVThxX2HWB3PQVl7+eY0xb6QQ0ky/1fKlbVUuyRI+upmQHJAVhjQP5U0mia0spLB19Eg0UbxEjNAQyY0mLuG1ZspHtbIygEgl2j34IKwVQ+1kX81JJJcJqCt6Eu+ziXzlSrkBtVr+iYwuolKSXLFANiwG4HhI5vhH37NIifO9eJi+57x0DNAX9DdGGHLZ+f7zo/nbcLfFOztv3HJVN3haYqjfxlLDPynfayfhbcdiUayBx5yjI3U0cCtKLSkskDWWcLOzNk2m13NBMX5JJhH/9DoNG9tSxArbgx9bFhFmryHGhC02SrIpQDdfQVTCFaXaVKlbp7+yzEuguD4cBPz6KMK1R0GzYeISE0tMDRqECJcFNQf0IZaKTll95cD9EKom/uCm4FwprMihA8xNW1qEmUeQEgzaFlO9eEuuEcq7zsO8zZsl9GifTIcNFG8+0NICQ8EhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Use folio_pos(folio) + offset for ctx->pos and cast page_nr to u64 before
shifting.

Fixes: 1eff23433e73 ("ufs: use u64 for directory size in ufs_last_byte")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..def96126af2d 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -215,7 +215,7 @@ ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -442,7 +442,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0


