Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C715F606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/0154gf
Received: by kanga.kvack.org (Postfix)
	id 663BB6B05B2; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EB8C6B05B5; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C8E96B05B3; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 163096B05B2
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 55D301A059B
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:47 +0000 (UTC)
X-FDA: 85611406734.17.AB81096
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3872E1C000C
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:45 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="W/0154gf";
	spf=pass (imf18.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798891545;
	b=bRIsKAic7HnZxHkJzoWrDupjif007cHM3sA2J/dEWVKpZI3uFmo6L9t0P8dIEmH1A9Isu6
	QjeEgQpQAv3FOUHk5P33vG32iFUMvFUjvqid1/fxAWBa9qdT6FjjZORcLFl+xmuS+nkcNA
	2n2l8/ZwdyD8adFmCNmmrD/I4WIPUfI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798891545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dnP/o24wmy3icK21FI1KYaKUriu5zV3Yi5v1tH98GpU=;
	b=jQe0iTPsSiIT7bWMGfosF0B9CiOOXBnij8D5iB4id/NbEuTJ0scue4Z7FCZTwc2X9XMECo
	65ajg4k831cGA9DjcXSnDn0z6IUdoXfyIRb49//raRJoDqlKagU7NykBMH9rD8/s/7n1WM
	FRZ5jixidX9xIygAxv6nq7/o7tVSaSM=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="W/0154gf";
	spf=pass (imf18.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67AE942EAF;
	Sat,  2 Jan 2027 12:05:44 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891544;
	b=2wPPb9Da8TwCb+CsBn0sbqkHfEpjdTkS8ovTFMqA3uGofUWElEcDn/NCkgl/5PsgPIYz
	 vtFQUg0UbtTa7LrqXhkYxRisyBLwnlieUNTAgai66WVu8M3yMdDs6nY11TrOYxhYLI11j
	 aM7zPC61zXP3dbaoPon1tM04AGtnzGvIhWyI/0Oi1oSqrGZTnNMPakCKgh2UVomshaXVc
	 QysEoOIt8CM2JbgOZV4x+o0JwILMpszj7GJqYuX5O8MAtY+gDxjZ1hHDC9nyJze1fzOwD
	 6arEh3TRkYOPuOaPA1QgNb6lgaPE3IrleT2s86zjHYdb4sT4g/4FiRoqPdX0mKuvd2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891544;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dnP/o24wmy3icK21FI1KYaKUriu5zV3Yi5v1tH98GpU=;
	b=uqqv2akoT2CFXsKeQnnQ29/wPYThMzyxpOQJRKrc2EioltwhCgg3saa2HlsFUmkfzbNS
	 5mMSZKi8S8K3B2CEu2ilPG+lA8/ZoALIBRVAL0nEqj5AZhEUUt6ATVc7taLFbYWrpN473
	 0s6P3vo1n6QShxFo7+HGIc+QecuWoiXYookgMWcO/I+Wzx4+c/bOrk7boHMi34D1cKASf
	 LqVu9s1uMHNNcf7Rd7K2u5O/t2F7Tjffp68MDJWeU0QnvD05NTe3h6HNL8qlJOOr27KLv
	 abS+7+w5iBw8UAn3jg2GoQhFTDU/Ha5RqvTymEvd4fpRUF0xlNGITe4pMzuFc/pupmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C782E1F000D4;
	Sat,  2 Jan 2027 12:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891544;
	bh=dnP/o24wmy3icK21FI1KYaKUriu5zV3Yi5v1tH98GpU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W/0154gfcpVJk3gNvlT0eW/S28v8PkXZCYmDuRBgVtpirJEiobNSxMUzKqKx1x0Ec
	 7xeRpUHWhDTdkKGhI9fBKtriv+ZHzBzOwOZvoszcQ1cGKRw9cQNO5HV1M1jiJaE7Ea
	 OfrMt6rQq7E7DjlYgO/GIyhmJmkCrfvpeMvTeIynCXcNei52TKdU7mCPHYpaBXN7GF
	 7pN2sC97ehE5se8IFPtzilO3NDC2lYgV8KZ09ugYW0FwHiduKV4OwQom0/Ygb31Vry
	 4bwn/wGxbVTu5daL1M5DPiGsZC/craw3oWvdAgS5Y5w08aW+AzXFptAVfWopJtesMg
	 O8MYfBLW+8RZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55D8A59585;
	Sat,  2 Jan 2027 12:05:43 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 07:04:36 -0500
Subject: [PATCH v2 1/2] selftests/mm: gup_longterm: unmap VMA on unknown fs
 in io_uring test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-cat5-gup-longterm-l1-v2-1-6ad494545f7c@mailum.com>
References: <20270102-cat5-gup-longterm-l1-v2-0-6ad494545f7c@mailum.com>
In-Reply-To: <20270102-cat5-gup-longterm-l1-v2-0-6ad494545f7c@mailum.com>
To: David Hildenbrand <david@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891541; l=930;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=pm1sdvHnVNCEAMzORUCqBjUWQMaMgjVx5ClFL8Fd0Nw=;
 b=bbEiwetGFhJ63P43+sSIWz0EVuh+ehawweKfV+lEZCa80zPIPi6Gsl9E7XwPlsKxCLND2Ivqp
 HD0Qf5ywktjBsMXon7+SQgVVFlUCFc+7WNraXRBg2WOo483C6rwKzWS
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: n4monwxyfdj1qtwfr1kba4a6wtqt1a5w
X-Rspam-User:
X-Rspamd-Queue-Id: 3872E1C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798891545-493665
X-HE-Meta: U2FsdGVkX1/BcyONDuVNo9HzS8h2mzIAoy8n5t6W9nTOODhaovJmyxmSqB5M0MfZbKxDBcmYoDMc5tT/0Jgvpc9Y3zPZFZNZclpmRs81PAfS3NnDPGh80tpYg9ou7Pcty7y66WEu2CGo5iFwBnk/RPJR4j5MIdVw+ZgC8Cdef4xtQdR7b5hRmnvmVb3ocRKQx439bTzuP8AXTGGz45LqS1ApZuX0d+Qh4O6db/ZoyjxY6sWn4SHKPY1LXeDZIvZm6MqSSUQT3nc8BimrRzeqNVx8pa2HeNBXp+My9ShzxdQbEvlHmI1EXbzVA+17z0pbOyhoV0YOhoOi4w3ksQbHsaipey9l32KwS6OP4RKy1JVrR/4bBGL1CPvKr3S4YIDkimpsS3YhlEr+IKbynLpbdMqQ1aelfEkwlUsrWDhFFEVe1o21pO/aw4DNiJrwUizU/AscnDEe2M9T9eVXEMESfhpR9yjtfIx2ZrGiyGMUbWg8DffnKEn9pKXQxnTzry+w+QZ2cmuOrF5RPvm9sokKozDBEE1KKxzsIsFLeg4rm5lx7QYs/AtphTbPEqmAAyFfcVi4uhHLIH5t84ojVYTcwc3ykFbYRbbMpAiYmJCnTFgTPi1z/M3ybZpwCck3N1/AnGn7kQAwekMk6JYX4zUCyN304beJ6ayCHc75ZtYjWP7VYQRz4/gdd8g2R7zDJgnj6yLyIRmyPcSqSGL98sjU98UCTdLawg1smdvIpgmpzYcy8Zx2Pq+xUnB8GOmE1FIwMWDi0gP+hIqSappRfY8IRoOn/IKG23rjXzJjcUN5l11/G6g14cBgxgH9IzJcR8SL/4g77cPuZo07xhQKtEtvbIhLlEox3Wg5lTCI5pTNaczjyrDmWVSQl+JXoq6CSbo7yU+KIYx/wYmIHLt2f4RH+R7Aq9N2wilZIABN7pcVhd+ljt5rD3WotZ1YLSWiDNmxIt64pUqRmmIUVC8Hcv2
 /b1rK72c
 ygin4kGA9VAgkgp6ACvDfoEuoPJEEgFfG6PAGcCnCUixBQXJckN/iRMqZRnc97jcoI2ViTksQC79JJy8/x0peBfvYcytwZ5sq7l/+EiHrU5f6dM9dRhDcSQAUmokVSst8WyqXz9fL2158lhOWxjw60PccdGqVrQ3yNWa4YmfNJaSFIaGQZvYRhiZoMIGH8Mahjys2+uUWiXeiViptbUOgyBsIP0DLlK0ORr6lZNLGDhQ4ifx2tYuaSJRyLIMBq93j+rIok4HM9q5qBfr/iTxRdADBtY13hpbLkW/VBVIJDy6cIdOD04OF9CneS/5cOi49bZrdt600Z7Y62CzFOdHv3gD6KYxQ9hN7P7/VNzdcQTbsCNrR9TqmoIhqFB5e4Bi1NAy1FWtlQk9KRrWa6U1WoDWS3JJjxyGZCgbuLu9E937dCYLXvBVQWtozcdLzK4U7j/iIVUYU5iofXGhPwYNRRwuAkOAr9dyJHKNfrIv8IRx1BDaqoeY1+r4/sI+srQ5eA6TMqAQaw0Gx0CHacsa7POHEHdyPC+rKDTaOtEynV/gT1X6ZXzOYb5B0kyEevupiAnNdt82yp1QuSBADtOHL2Vl0N8uD3miLjgzvu62TuJoaNXlqKMpWHNEJw4b2mKBZVVmzanpMk+J1vi9QvtTZ+c0LIi+H/a9ZcjSPJ5kXyBIZmPeb5WrvKFogHfkR/x1Zn/nTsOAzCC9L7pRGxjfvUIA/iDyuGo9OFDC0dAhGmvv9gFo6MCNyI3mpWihml/OhIGATZFlSqTc63xy95ZjlNcfHF2za6K/bYnWIuHJXUXo0uazyxm0IrHWLuSqFhnChzJpO9zFWdzSqNCc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Morse <still_@mailum.com>

Break out of TEST_TYPE_IOURING instead of jumping straight to report
when skipping an unknown filesystem so mem gets unmapped.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/mm/gup_longterm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index c9d8b44912638834e70cfaa0e4d46a4648701268..50164e3d036717df1e86b55fcd4fbc2c03217eb5 100644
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

-- 
2.47.3



