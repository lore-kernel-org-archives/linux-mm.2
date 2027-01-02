Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37EC2606A690
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9iEL24S
Received: by kanga.kvack.org (Postfix)
	id 486776B05B9; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4642A6B05BA; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 325E46B05BD; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F10496B05BA
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:45:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 77A5FA81E3
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:31 +0000 (UTC)
X-FDA: 85611355662.09.DE27E82
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4E24720012
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m9iEL24S;
	spf=pass (imf31.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798890329;
	b=WPfuN3Ktaa9Xd9uYuW0A1YIoaGe7BlfideyeXC0ju/fpfYD+zasHIc1wfp4jtf6pGZf9UR
	lcaFt55fv+9CM1FvU6C230KV+k4M6WQjY47SS4V/2ZHjKGRlcLURMRTWE3kxbqZqIiDeD2
	CG+/sqd08X3bfLoKjaOIY91sKahJ6kg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798890329;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/UgAXDBsnBQ8gMvoFCC2cSv8A4OZB//hzi5iRA5gHJ8=;
	b=dE/QTSadal3xWaoTZNLLFjwXDd4meVPrrLxTviUmQFxtAl6OhoKkaYKSbPaznopW4Ea240
	YWyqaReuyVDWexub6oA6Ylh0ACIUj0KNJlfeb8MIsVa6pVPu/0WoPuXtEja5+nsGnxLrz8
	56aS+B2BKeoxkwtzml1oc2LkmhNIQyw=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m9iEL24S;
	spf=pass (imf31.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92765406EA;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890328;
	b=bBQaap8fc5SShm1a7ykQVVqWeumY9i7eslpRCrk/rrUcFS2AGGWAB8KgKtdFzUUidlo3
	 3p5KlqlxZuXhq2UI4bkUh7s5MRMIAqrgy7vZyRs0j0v2eZezU5CvMdXA71oxBl7CoJ5o7
	 k/eUAIlm+odGfxR743LyWa4YMW2LH/3MMtx+UpoaRIUNTn2bzw0HfkwWHRBJ2P2hxYtZ+
	 oOhPqlbY3gIoUXRGBJxm4jQgA6DrWYUOK7pZ4qJSZ13M5TTHM6JPp4EqPIV3izpp5vUvv
	 hqiiSnCyM3JfU7UVaHpH0DKqcJ4XNR9AYaCSPyS9pBzmavLT+psw/ZkUKPPgZlutFDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890328;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/UgAXDBsnBQ8gMvoFCC2cSv8A4OZB//hzi5iRA5gHJ8=;
	b=vhx5LGgV8ra7qCX313okSbRKGuMCmxILhDp0YMfhB27XWc+PrC0zV6a++v2irqXv1dBp
	 mYXjdrwKt2ud9MW+8O5dh+clhy4/lmqoc7NM+JiTWETIbXLeP74/MPa/XdmR2LJyOgiPq
	 ZItagLJhfT98EVH5v3yrI3Q2LgyDpM3EY+e0XLZExpp6a2f6nCRohvkCsnfvfCSBvmGUN
	 8N0GvO7V+fG/J0kzsUmk8C9mC/Kl9VyW3LvRH5Fyl3QBN5SZosVuh2po+huQ24cmKmwir
	 7k+rCoCS+edMNCL10vXll8uqO5xj/tSXHKioVGNdCFuwNp6+LmrlD52LFBYGND3I/Vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9D011F000D8;
	Sat,  2 Jan 2027 11:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890328;
	bh=/UgAXDBsnBQ8gMvoFCC2cSv8A4OZB//hzi5iRA5gHJ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m9iEL24Sxbwq4fn/s8F6GQRIYMP8YBPsRu99L4AWz1kOql6vsYkvKYVowPKksGylv
	 IO1GLoHQ7ThqfitPgVBJ8eBjaIJJnwd2d6Bdz4g3dTl1gXGiI8A/H3Vc6jAzOQLXdf
	 DN1ZdvdsNZsJwxH3TAfb2XnsZn3HVhh1vgWQzK/2AxtUXDsO4VxxcEwfhg6neZdYFZ
	 wNWOcnQFjbvTs594iO0wTmH4CYSHhhQP4+XoRz4DUhx/r7c3upnTUxSE8+9yaNcYlR
	 qw+6XJkmAUtOfNMMeEOZTi7H3NwpngYKXf5bxusWTPB2ohJZDSGPgBFWcu9mCg941N
	 D0xwsKeIdCmgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F8FD59569;
	Sat,  2 Jan 2027 11:45:27 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:27 +0300
Subject: [PATCH v2 1/4] tools/mm/page_owner_sort: NUL-terminate record text
 before remove_pattern()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-b4-page-owner-sort-fixes-v2-1-98ae62354c64@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
To: vbabka@kernel.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
 david@kernel.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com, 
 topalemirfaruk1@gmail.com, ziy@nvidia.com, surenb@google.com, 
 mhocko@suse.com, brendan.jackman@linux.dev, liam@infradead.org, 
 rppt@kernel.org, aquini@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890327; l=1653;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=4KO74hit68K2dQ0/HGzPL2iXAlgsAF+6zuQwN4zVWeA=;
 b=j+jXS2RWZSv6p42BIimn7SL1QV4JiiT3eGwfs1jZIfr5ye8TVhulC1Qst4keoY02HK+algUOM
 mjN4o4MiE4tCFbLnA0+wUCrOwv76hDrlietRxqt7pOdvovK/4tYCBe2
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4E24720012
X-Rspam-User:
X-Stat-Signature: nhfm4a3edoeifhy9uzdehaxtmtj45kjw
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798890329-747339
X-HE-Meta: U2FsdGVkX19ijUHQnc80nHHAYX0KkIjGZZYqmgDd4M1QwOpWtHEPQGvocmg6DW+3ToXonRBNWGN7ZRK8uWhhsHS2pMnDrWW2h71mNaciuWT5jmrRshqhO8H+rgmgPxQKXe5S6bROzAFLWjJ3jv5E79mPLsleyE7zBBLxjDTP9ecYQUY+E7Zcppn7JhHoTTp/vdt/xSZzBbxdE8KI+pI9mHkVoDMgnkk864m03D+r0Rt/bMpEz/R6REwU+ls0bKAl1yhkFmHEKEz9OQRsxXZP5Ef+Dq9d7bUnLsb5H6HJL2KAx7L6LibWafLnjSsRxYeZiVMfHbCuOIB7D/ufHLPebISUQjM+gAnNSg1OG1scelsfmpQoJ9GOYAfNV3NrLGr9lPHgJMD2eG3ECXk/CN6EnvhEVxQZWizlncNZYz8feIUxwx5X2W7kfE1M/8PBp6aEu6jX80I8PkzUPAt4/Eu5zDZ5VAwtHgBzqgSZ3gnwsUXxgi9BFNjpWJnjsabVFIJf5Tk/6pMGIdrS6YgLSMiV1rmqVRX7Qa+0AMhlZkfPLT7mEJUDAMC1OHh+khTDoC8YVPfrTD+1fn72UCemiY/Q3bVSaT50VvJ1yNenbIVPoP7NVOIZEAi2sEDiJfM7s/kp8YL+VMUXBSYBoHraEk7xl/64V3kW8YqsDjWYA64QQtxIi6fVrdLiR3+N9w/GNS0PrTYgYvRIAQzIMweq0kGVxCLXrh+XSHl19RDEo1/JkF/ODdeQyBzifIdTtRQ7N5sZytW+OdlsPS/G8FHju7BqVT7nGDettAjRNMCwTlfdMV5YNvBS4W1yYJLxRJpK5JPyBhdl4PCngrINOoKyEDOEijaQtAlm2I7z467Nj2WrDY2b0r+urP1NzlypVQG5LyI99Dx9rCsamGhImFURcL5wXLA1H7dILMNxLw01eGbHsp4oXnB/blvl/SaUzmDQdpTyB4A96XOKtdZjKG7X2F2
 Bd42niRq
 wG9tk7g7doHlnTTUGjqlUBQP7xn/10UQP5/1hZyzJpdbzl2r5qjzLyejGkeDt7vsODF1Ah9+30WVOKAFDl5jONQIMwLX1Xjvx/vU98ZUPno8/nM0aCbiNXK/KzVeY2VxxwIHFB+/+hhkdbQSjhzgIgeqZDsIvllvmb4oRwSOZdltfH0qEVoHfcQ8Ie80S+UGQOWwXpmH8JTdSHtaSYh6gPElJPAQHeC2HSyERzfiolegnx/wIdJOFHvVGv3iU6ZpWv/ntGwL0L1d7A2jKBqFEGoDwPC7uMcX6cS9mVyybJMerM8SzY/QwnL4WYvhytGXVDyfAFShpxeJ58Tlf5a/9xUwTNFdWr1VXSEzRHovHJYhV9ZANSAF7TcjUPOpqPTJvmf5hNP4tHk6V2U8gub7HiKJxtmp2wowYjqt580BOeuVx1xlK1/+ufucNNIbJEFcGeLzPLXTIt5IMhOGi9YpeNUTbXrp/LMK4hE6gi99r3H+piuFtw26RYDpOPE0VXXPisCBmb8GqLzXdJ9PVL77u8FVc0v6gmmm4gsrTgpvbGExAVEZgP89KW3nPf+ALtkkPo2QpFsE42+ugs8NwVRTQvv+fuRnX2VpS1DiIRuBMrn+oUZCBg9kE9Gd6t7nQlg7Q8lZQweogspgp4cphqZOiAqijVYjDvd3WOSope+NFqVutU4j+VFkE/zz+yNmstEFSv7UcZlYhDIEAD9E1/9Hvbto+svvBjaia4dp/cI1Fkli43ajmkNJQyodW/4xVIjqM/b6EKZniRAo11o7LviKHcU/ZoAMVi4N2cnAX1+eocJvjqXYJ/oVeTpgyPJguBjEYcaNdzUg1fVVNSflXIy5k8UULx/smLUia652Lc7PhGGcUtTuL14jaV5R0MSMda6pjcylb8PRWlJZQ6xnQUP0sprpH+2ubIDc8Uiwl/V2UM2pjExpELUC0MjXgH71dyNyCyAmO6ChTes1vuwYOkEXDVHbEE1Vx
 QuAs2z/g
 VFx2sJ78BskpZL9XjOagg5RTOY4A/sYu6EBzySQAbxMfblrckGjMIjlUQ+bbXz8dpNH0C5013F+pFhiNGgUyi0xLbmwJJsUhzZayIhNzlvjxAB7zFn1x3VP2PK7cfjLg2JprMLPK050ruj4dtuyx1w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <linuxgundem@protonmail.com>

add_list() copies each page_owner record into list[list_size].txt with
memcpy(), but only writes the terminating NUL after the optional call to
remove_pattern().  remove_pattern() passes that buffer to regexec(),
which expects a NUL-terminated string and therefore reads past the end
of the allocation.

This happens on ordinary page_owner input whenever the sort is not by
allocation time, because the timestamp is stripped in that case.  With
AddressSanitizer, a normal record fails like this:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 248
      #0 in regexec
      #1 in remove_pattern tools/mm/page_owner_sort.c:251
      #2 in add_list tools/mm/page_owner_sort.c:597

  0x... is located 0 bytes after 247-byte region

The allocation is already len + 1 bytes, so terminate the copy before
calling remove_pattern().  The later assignment of the terminator is
kept, because remove_pattern() may shorten the record.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct collation")
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
 tools/mm/page_owner_sort.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 89e59bcba2..ff64315d03 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -593,6 +593,7 @@ static bool add_list(char *buf, int len, char *ext_buf)
 		return false;
 	}
 	memcpy(list[list_size].txt, buf, len);
+	list[list_size].txt[len] = 0;
 	if (sc.cmps[0] != compare_ts) {
 		len = remove_pattern(&ts_nsec_pattern, list[list_size].txt, len);
 	}

-- 
2.47.3



