Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CEA5606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 09:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnr01SiC
Received: by kanga.kvack.org (Postfix)
	id 361016B00EF; Sat,  2 Jan 2027 04:51:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EAA06B05B1; Sat,  2 Jan 2027 04:51:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18CAF6B05B2; Sat,  2 Jan 2027 04:51:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFBB36B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 04:51:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2742A16023E
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 09:51:22 +0000 (UTC)
X-FDA: 85611068004.19.5F14A05
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 078B040004
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 09:51:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rnr01SiC;
	spf=pass (imf07.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798883480;
	b=u0E1E+HESYUYlJK5NeRXZXLtuvwSZaZJqgfPLv8CAUOJWXN6qH659rLc9dFhTO3Blsrd4v
	fce2Rp8GV53PHmK0tohZrfsv7BDN93/HhjTYPhq0mRUwEhKszpl5BHEKvx4cN3D49vvO/j
	6BGJXaeoAwTpbIkJ13dUBC5Fgbd50mA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798883480;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	b=kWk+zVYVk8XbOuWVFHAp4qGod6NODNWRH83C61NFzcAkQiYC8ZNrzk34EyA6IrpMgHeN2n
	uIOkRSsOTJ7I9IhyxIpdEwIKNHTRJoEyrRe2UGkIVfOg45F5QzLzCz5W3TqL53B9CKObhs
	lbtC/wWlnkrimV/s12ZiPyAK3uwd3Rk=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rnr01SiC;
	spf=pass (imf07.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB84443ACC;
	Sat,  2 Jan 2027 09:51:18 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883478;
	b=izpA1pRAEIFTCQJ95LIV5N1741x2xhogQmccRwCvBfCxa6ULJzdP0xqbxiX1Cc8fYcDZ
	 lBIMbWDkSqo7jUJ7XzDlvZNTwQLk67+MYQcsx6PhcZ4ewQNPV/ABbmh/BeUXVgtsBMefU
	 tHgyUcKXchkKJA51v/hkUWksEQJkIq4kLPqJJHC/R8gDENnvMyKmXh3OOCSKQsORaQ+qu
	 eiPMa1Ubd2zZna3gKgCPBCWUeD5n4l+MLAQIKOqjhk1mMdosa5Bue/S3MPC7PrYmYGwns
	 8DRyv06yHBsVNlo3DXVQDSNTu00sScv+zxfJO5IYJqqypfwYcZVDVtRiLKDyp2NFDEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883478;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	b=xm21DycxV50kPRLpV1n2swrOEXwS57PL+kf0cFJ+beYTPtkne3sBwTzqQXdQKjJ2CtNi
	 Ihg2NfxSwQsZ3VDxDzKMkkebuK0whz3LvywhYclKXEkl58rlnOCYxDpa71nZtuKNbzE3d
	 8lAkKeJs1+3b0bqqrL4VVD6R6Sr0sRYOM4hERx9hYbQBqcPem1LtBQ9ZqnkiR6CliiU1Y
	 tJDNBRpYli6OZHHyB9OZQdQVyGfqkcgMTEE61V7YKeuaAYTLAr0QrKrxGYbcHtDk+C5rT
	 OK/zZdO+hkIQ0O7jCEbT4qHz2nrCztopQYtwBCm83IdaIHh8jJxAAFCBFefEaje2QwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CE061F000C4;
	Sat,  2 Jan 2027 09:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883478;
	bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Rnr01SiCG5y9eMhsvvVYkf/G762hd9T/DfWMVh0pNkWoqg5+z+HsCIs1iTAoQDeIA
	 cXd7susXsdfFgw4prasVgLQrZ6+Xtwnj6J1sVyAY2xdywLe6VxoXgWnzt/6V9exLuV
	 j4tZ7hW0ZV4nKm9p+sU6/JNrqPdExOfn7oDM4VbeIgm9JIhUaMJTrQWMRXdhH63OXP
	 tmVABJtXmAgJEp941LW+JXcrrs1sv8tLUlKvLWYkXkkaeqw5otN70jy4L/hYwUEB+z
	 7Sj/Ucupgll7d9zE0+/pRW8C/sFI3EB1Y1KXzzbHWUu7+bZzTDFBhRh1gnOTI9K4Sa
	 Zky9/ptPxCEkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B34F859515;
	Sat,  2 Jan 2027 09:51:17 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 04:51:14 -0500
Subject: [PATCH] selftests/mm: gup_longterm: fix VMA leak and mkstemp()
 error path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-cat5-gup-longterm-l1-v1-1-9a1a2eb96ea8@mailum.com>
X-B4-Tracking: v=1; b=H4sIAJLIOGsC/x3MTQqAIBBA4avErBvQAennKtEibbKBstCKILp70
 vJbvPdA4iicoC0eiHxJki1k6LIANw/BM8qYDaSoUloRuuEw6M8dly34g+OKi0ZNtTPGuMZagpz
 ukSe5/23Xv+8HcDVuemYAAAA=
X-Change-ID: 20270102-cat5-gup-longterm-l1-128c555c9bb2
To: David Hildenbrand <david@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883477; l=1585;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=Vx8etHmLkZI4U/giyfxRoQpgzyAl3EFVgfL6kg9STh4=;
 b=nkGIotv1Wy3GRCCzImN+vxjEHEp5L6HnXvhC5TgNvp57jujfylbuFvxsMI7U3rmIIrPLAIsO3
 tQSWUeRpbGOCuvXCHvme3q0C5rfs2RrEexpNLG4Z5TNQJwPYWhfJU8g
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 078B040004
X-Stat-Signature: xogbkxopb76k5txt65hosjp4bd5bjaka
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798883479-538924
X-HE-Meta: U2FsdGVkX18TGKDb/fx4k7j+GyUVZtPNLPWPI2slQ4otIEpXsqS1onCC1QYkOaYIV4L7YhFDNSBGLmmd+gP8k+lGYso6N58TQHSi+IRw/IdKNfZgo4H6HrH9HEJESKbgp7agrWia6L6U7lSfb7yYJfA75vVjp3d9Rtn7gES57wx16VuNO2Q+9fWCFC7BS6qH08jv3GJrHsCShNttqaeNmvWMGKFXm0fINjrWfvQTB6Gp5wmR/qaVImB4Xwg1dmo0RKKwoEfuCk3Y5WBW6tIcQ6VepAH0qEzGcAML3kJW5gANPSq3lDKk+I3LlMB2ey2qSt7vbWKj635pnslW8ZRR4Mch5+BjfA//TytjSSaJhBPasspQ6zsHmr0EEjg7hYw5Tjf0Cqo/B00lYzvCu8JgKg13XDnM+/GKvpS5pKwo80tRk/3Y7EQ5O2KN199VDWUf30TrjTGikhqfzY+wd5xTe3auUW57BzLfyMviTyXoMQB+tsOP4Tc3WhUG58XyEoagJiVUNJnA1KL128+EaYhk1cSgrrOYcOWYtk3BNSl0jB76Kr8CpgN8yGRX8vGtxrJ+3q/ylawdGhgElkZqB7VY/H8089CpjEywLL0CRUoWAVwvuLny/CQIjpsqJys05pI8mgtdmrJigfUXYZv2hJ1XWp1YnkV6MpNt3DR9lsSPkMxcvj6QkFuFlU4FQm+n/rGhd/dRjOgBYwDK8zKSHOZeV+VUt25AuZW1a43s/IfUxRM65hNPFmG8cnqJ8d9bRgNGsZMNhUYI4Oynioee7Myg/fVH7rMfATiTHznalxaQlCtCcEqv1I+S3bNo7Pg1tU+25v/Qr7MmtOSllMpmyxK3QYci8w6H/0M4/KnQQ5wgY1M8zBWOZk4LX0hDSAgl809o2nrXwRtfDgNecXSAjqXHRoymPXXl/hxczK/7F9baTT8hI5agh0za4OJv51o7WtTD8sQAYc5/xV+RUM/lUvO
 eU936edu
 7cpFp9qggDWwJ90Uct/fkleC/dZqL2qa3rk7+h9sZBh//Bi4kPgFF4JyZgqNueOma90qy9xCGzNEaiF2OgClwsvd+M+LtaJQvURr4bjUFiiWna2xQKBvw0NtEt7lex38YyNWCsM+EtCIPCLu7rv2YW2gQoOzhFZLH8FDUJUaeD1PBqQ9BlxZiZJe7ydi2nqyVbMcHuUhNXS/qEtZ9k7OrFE1Yas7us6a+IkeKQk2xn4vsIwxthe2EBoUW3ZBcFi7JXPrrTLOetIsjvq9t38LXA1TT58jR4QSG+uCiEq/bxFTuZQtyNOQoOl1hOHkPNJA2iHwKck9EYjgQ531YbynxJIzKXv1EPylfBumNIFXtQY4jShEBixjLw5Bt5MjohdrbYrIYVvMZnu851/iUunyy3WjiGBoyI8Zw7HVUzqA/sz3xqrwIp+mHlKkbb+0sW2bmeWRvbj0Fynh6aMoHkahb3yju66joJ0fceDs3Orme+0QkQJTYiv808P5lRPrJ+3JUbHmLRS9S7qGPK2tz2e/NUfVq0IEN2YF3YdGGovOnB7CBUj46+KOsd8o2YXYVOFXo8HrInCXNeEcf/Mdjod75wyJ+/zuMearzc79KYaHDwtYCLxDnsr0rOYU2y60NZjQhsAiykkVsizPasc1FBceKLcswKFpIgu7Q/XrRqIOQ4f9kdahQJlALJrPgeldwXW+TPpJRfnGnQKKnT71DZPA8usgLKuAM8Htwo2S2AIxgXnAQvEwGeeZR3TXGBg4cvjhAIV0jrB6/Hw6WnAXKzMaoAUIJJsU/c9YUrBn6x2f1isAO4B/4yMg89tZ5yMIgpkfJ1lrb2NkmL+XfFT8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Morse <still_@mailum.com>

Break out of TEST_TYPE_IOURING instead of jumping straight to report
when skipping an unknown filesystem so mem gets unmapped, and skip
unlink() if mkstemp() fails to create the temporary file.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/mm/gup_longterm.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index c9d8b44912638834e70cfaa0e4d46a4648701268..ec9e5e00c5382a9d9bcea1909f17db2fb13a13b1 100644
--- a/tools/testing/selftests/mm/gup_longterm.c
+++ b/tools/testing/selftests/mm/gup_longterm.c
@@ -235,7 +235,7 @@ static void do_test(int fd, size_t size, enum test_type type, bool shared)
 		if (shared && fs_is_unknown(fs_type)) {
 			ksft_print_msg("Unknown filesystem\n");
 			result = KSFT_SKIP;
-			goto report;
+			break;
 		}
 		should_work = !shared ||
 			      fs_supports_writable_longterm_pinning(fs_type);
@@ -348,10 +348,9 @@ static void run_with_local_tmpfile(test_fn fn, const char *desc)
 	log_test_start("%s ... with local tmpfile", desc);
 
 	fd = mkstemp(filename);
-	if (fd < 0)
+	if (fd < 0) {
 		ksft_print_msg("mkstemp() failed (%s)\n", strerror(errno));
-
-	if (unlink(filename)) {
+	} else if (unlink(filename)) {
 		ksft_print_msg("unlink() failed (%s)\n", strerror(errno));
 		close(fd);
 		fd = -1;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-cat5-gup-longterm-l1-128c555c9bb2

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>



