Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72AF3606A33C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmn6P0U2
Received: by kanga.kvack.org (Postfix)
	id 22AB66B05B7; Mon, 14 Dec 2026 17:56:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 200E06B05B8; Mon, 14 Dec 2026 17:56:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CB246B05B9; Mon, 14 Dec 2026 17:56:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C4F536B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:56:38 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 28E251C3F5D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:38 +0000 (UTC)
X-FDA: 85544099676.30.951A77C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 570974000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:36 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zmn6P0U2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797288996;
	b=uI5qocgBdwRkcFyCV6AdkHHCnTts4nPG/EeAr3vS41g2mOISUlT1YVzHR9T66dgzpdiMpn
	v0HUPu52fD6c/+XzHkXMlasBtlP5YpGP1Qwmb7hQdRJNVjtqCAmcY322z7PWD9YBDjD3a3
	vl7iitXe9Vb/QMLDykWyhiT1dss7jW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AgvCbtlT8YMrABaKK2KwpqFp+7SmhowFFWB9k0k7usw=;
	b=cUTkuyxnkzRiazXZKTrDHHSGbl/web8wNbcURAZ3LwFRCFisr/x3anqLCFBMMmta7wSzKr
	4TC1ZsLuuQa65dyPJZPAeaxNGxa9E2x5RAQfrx5JB5WJzj6KYY5O7zwuFAzmGFJHjsld6S
	rIKQQrYpHUZiTiRMARoxM68pBr7krJg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zmn6P0U2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9B5940478;
	Mon, 14 Dec 2026 22:56:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751E11F01564;
	Mon, 14 Dec 2026 22:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288995;
	bh=AgvCbtlT8YMrABaKK2KwpqFp+7SmhowFFWB9k0k7usw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Zmn6P0U2ecX5wi0g5btRy/iInUWhCQmcBdxCVtbxbavTJMFe7CKJE+qsmibRi4Qtd
	 fKpx/CKWXbdEEqdnS+c1q0g7WV7bON5tgH+l/G2fvK7dnUhfs9Py2sgD+qxUbNlqKG
	 V4WC9jpOdT4e+1fISsX444m/nyrUAjwFgdov+e66za+pISfCokCctUurHr+fBhi4jg
	 jJlGnCCbAVsbwRszVIqK9Mmim2UzqPCAelTFbTjGG9BIWLQFuoO0u+Zbn8Xo3qKItD
	 1J2r/cfP+wNUmgT7fpukeDlFA+zdmP1mWHxn7uE9hwv020ES64IoBmLdIEBs9Fd1SQ
	 Ac/tTzND1LgLg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 23:56:05 +0100
Subject: [PATCH 1/6] fs: update outdated struct file comments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1925; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5tth0Pgc79s/4+XrIlIQcKoJuKlMJC/ss+gjMxJlvP8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQR6ZeI2HSDV6HU6XU8lCCybDIEdP7zArvJn
 6DG8iEZTP2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0EQAKCRCOsFbVPuyx
 LZRsD/9ro9wtt7ecRVfk3ZNtfT9uJAj1wNM+OnM+aE5J8vHPwa37xTcrkrRErOT65hkjRuDWn4x
 +FAYd4KH9JG1NMBE/qU5A6IKCV01Ap6fx0foIT97oJm4mhFY19VzNdIjohlCM4fvslRwJNlCsV3
 PBIQ6GyH/AXovVTXr4UVsgnbtOkwmBfUme45TmTAYTKS1IsKmkDNMrr/Z+4w5f88+7YFTqU5EyX
 V/wlsEXPKjoWj8oxWin614/dZpBd/wnNcJ5scBSwzZ9Oh2qc284w/9fASpkzZ0b1RBvyVq0Zpmk
 lgtKh8JCYjibTQwLl0pgkBQw3thTcIUzmeAg53bHCi/lzWxjWVe0anLX87yRrQldzGLQoDELK2m
 ywQnEiVke8lnShmr12XI5jx7YFpb7l6rHo47yk9p8eWdsGK4naIMiMKkZt6fMezw5UqYXVV8riH
 8iQLhi4VdpxYIU3OL1oUT25FM5HIABBsNfYZtrbEqysZPo9eHFDOecU6AJ3uTfC+km65vjkXA9q
 bqGPHH7R/5m1FaOdds5GGRugJ0xhJQ0MXI8fQ2TGap2Wm2kYvFksp6n0yLEQ7cR5Ca+hPSGfJIw
 Ynbi8lfd8ics3pvXTKLmj5Hb+fOX9v7aGG3NXySAjvAb964tktfz3sefwT8diFG45thnzJT65dw
 bVLd3fZq/ffFbLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oycntigz9paa665wst3ock83d1xraqmh
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 570974000F
X-HE-Tag: 1797288996-333177
X-HE-Meta: U2FsdGVkX19r/NrpEm+r+mt+hA+egXLUkLRAwdeu120IIrzNb/wNH/4NHV5oQk+7CEL0npu+TW7PN1lZzLc86L/1K0VeFOU0Ok1N0Btp3HA8XGvs47OSnpU07/64i5RmtYmDGzy06TSlSY3OBBeqap7RrVPQ9sRB4fZqJiecrxzUXkou6vhWf+IUSrCYK6dIjLyubHgxi+3jhNw8puf/zlznfHfSdNNp0GDvB259TcJfSH5phVVtl/ySMDZp2iyAMq96wj0hyPxwBGEuDZTQX9np41HqSfUy4ptcTDvcroQ+KzoyBiOTCW0C0+XlAxMg36Oj/ThDs471ctke4Cx7lsKRpN877JEqje2kndEREjtiGJF6kRPBIbJzdAAo5OFmvJZMzOjjlKpMq4EeyOi/CCbG4g/WNDxK6XK6s3Y9oMdWc/is9rfJyy6rGySsnEdQ13C3ClHTe9rdUv7BJWO1Q/cLnjrYrfRPT29UT2OzK5uDO4JkApHeuPqBRZasYOlK5xfnzX/S+zlcuOv+vlUYC+mznw3gLAr2geKxShYqApR5+eglaVhQ7yeJObbrUFlenqTcnWruGYGq/Cyz0S/U5XOTfV5wP5iZm9T22BivaqKOYhKbxitFkezKZJdDASTgIr9VgMXXe+p9sLH8ktH58xOY/DjUhANXnc43dFNCmlbCN4YozDF3mxZ9qx8DXQ03d8MmUbG89xPSl8OUuwnkMVijpIiLXOIM+jXmZia9CpdGAbdY1+C2A96gw9rbvrd1x5GcIgyQMQrkRhaGmffb/r1rWQZhEkEEoApA+tzhERoWTP0K8J5TB7IZohDLXqNgMkw581RYdusQFJByPDUlsxneH0W18MLPHaDwZL6XCAz+VuwBEeUO6hMk9TrZ5OXxbz9sCrImxJtzYzBxfIxopv5RYE3Yet1AajrHuKsjQwKdrEqZSnadAd4mi5F1Gfz0lb/2W9oSzYUyt1Lw9HJ
 8CIsNF5i
 +kIsR8+/IZtqPSu4fA5AX5sUlB5uKueT+MGb2CAQIdrOqcWZcwNmnyN3MxKRlxWKboTEH6UYa8uEzyMJnu9BJC27CkRFcHMiyNpSuUX6f4JWpB6hE6SS6xQt99JOdkg0/6ACsy38jUwOt0Z6+L8Ue+j2DENGpyBVAbLAbPcFOwQJCGsFx5dg9lmResKrrwU3o/0CiMtqNkzUccQzXLrSTXQJh4N/K7XJtmDeQfbygwbb/ybugvmAOuoNUobHQcFDwXitodbzHk1X7Ul7GNFrl/F5nqZMBiVYnzVnwCAln5XpQim/lk4D3TYuMFDw9lJLxkHn5wdjN9uk7vGO6xpkEqAUOQkdza4rBS6Ahrf1UZ254v0BiPA4Hr0NZ9TGhrpUpL8XXmAkdVygtfYegOyFoqgYBYkudIN8sfwjHo22tmf6arbtD4WiD5LmEccSnhRA9delqvBEmhkQJ/e8uNJKvWWbFIUJ2hJ9nmIMC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comments marking the cachelines in struct file are outdated. Commit
11068e0b64cb ("fs: remove f_version") shrunk struct file to 184 bytes
and commit 25500ba7e77c ("locking/mutex: Remove the list_head from
struct mutex") shrunk f_pos_lock by another 8 bytes. So f_wb_err and
f_sb_err are in cacheline 1 now and struct file ends at 176 bytes, not
at 192 bytes.

While at it, add a comment for FMODE_* bits 30 and 31. Commit
210a03c9d51a ("fs: claw back a few FMODE_* bits") freed them up but
didn't add a comment for them. So it looks like bit 8 is the only free
bit left.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/fs.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0b638cb096e5..352fb2c31471 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -190,6 +190,8 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
 /* File does not contribute to nr_files count */
 #define FMODE_NOACCOUNT		((__force fmode_t)(1 << 29))
 
+/* FMODE_* bits 30 to 31 */
+
 /*
  * The two FMODE_NONOTIFY* define which fsnotify events should not be generated
  * for an open file. These are the possible values of
@@ -1283,9 +1285,9 @@ struct file {
 #ifdef CONFIG_SECURITY
 	void				*f_security;
 #endif
-	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	/* --- cacheline 2 boundary (128 bytes) --- */
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
@@ -1296,7 +1298,7 @@ struct file {
 		freeptr_t		f_freeptr;
 	};
 	file_ref_t			f_ref;
-	/* --- cacheline 3 boundary (192 bytes) --- */
+	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */
 } __randomize_layout
   __attribute__((aligned(4)));	/* lest something weird decides that 2 is OK */
 

-- 
2.53.0


