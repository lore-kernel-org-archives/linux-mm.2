Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0FD8606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPEEozPX
Received: by kanga.kvack.org (Postfix)
	id 529DA6B05B1; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B2F96B05B2; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 305536B05B4; Sat,  2 Jan 2027 07:05:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 072C76B05B1
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:05:47 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7BFAD1C3DB1
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:47 +0000 (UTC)
X-FDA: 85611406734.26.F682010
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5E2C42000F
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 12:05:45 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPEEozPX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798891545;
	b=Ovtns5KEKPQlczavlyYG/k1MNCrT7ZlqzyOeI2kZqrfBoKXu1HuB0V3Jd1Wte1jlvDoa1g
	5w3PUMwG6ReglxIjuEfW0nS8j2vs5MoHE4IFib4jC2qJWAfawrCLBOw/bMt6FBIEWucV89
	hb2NHN9alvtT07Z78b/EH1dG1836F/Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798891545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=elg2EZwAKZhhN18EiOsk32mPJh/31Zag7WMSOLaj7fs=;
	b=YFLDC38pdoWIbA69kvu5+41+LmdFO7vy7MMl2i5shzWCx7Z8o/0oueoBGxxkVknf2hoohm
	+b8OoLkBm4Lxyb0+kedBtupNovt2squV58JChwp9ADNajy5rpgJzvmhQ1iC9eT95Ng7aah
	vm0fQEnmVU3WplsD2+/+9o4TbLvjp64=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jPEEozPX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+still_.mailum.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+still_.mailum.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABE5F44323;
	Sat,  2 Jan 2027 12:05:44 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891544;
	b=DxqSNPjuhW7QjrKa3o3jos2tZFgwsgqZsy2SyU52CdAzU+rivkgKc03AG89TQQpvxey6
	 VELCmoRUtMnzHgc5l0T5aECczUipAtH4dsrWoGGfpxL+PdtbfaHVFGDS1FBvUvQj+jeG7
	 0VFDUp66lGqW9sg1EBpnI5dmZ19ynxjadWYYf34c4dFJZiDUFFmXi0bsg/8VJUrHluHlh
	 YfIq30XK35HGsLt+OC7hkfgP7WrECec6VfHlEz3F5aSlR1ODjucoxfJhD4UsE0Qhbzx8z
	 KFSszKY1luw5LrV4+MAyHkrAtNF6ZJTId5jTE2ESLLpznTXCvImVMFIxu+7klYKAMwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891544;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=elg2EZwAKZhhN18EiOsk32mPJh/31Zag7WMSOLaj7fs=;
	b=zFScCy2K+jB1ozGkzRoJOig3a0YC1RtOET6/f+sJh2CUbm/FnplN1OO0lTqOcpHHnCAU
	 3nBlAToO9sH4A+BnLv3owofKc3fxTO+xLOfx4JMBKvdmNrRw0ew1L1cV0SrKJOU1Zf/LR
	 x9ZJJAUThx9iFZe7JgKQda7upKU2rqM1NRYIYkaDDt17fKqVFLCy+LhSVKUNt9BT39YX3
	 ya6xFCIwuXad5ys2CM1gUcvJ7n/+9Mvg4t11NLPXlIr31MA0X+I28ZQIr82LnoraUbE/r
	 b234Gsnc7gVg6hjOG7YrORwtUv4bNfqF30kpsPQxAXj/fCq3HUmSpwjggoP7T0127LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 174071F000D8;
	Sat,  2 Jan 2027 12:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891544;
	bh=elg2EZwAKZhhN18EiOsk32mPJh/31Zag7WMSOLaj7fs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jPEEozPXu+SHsh9a5QQ0crNoEfveM8oibaLBVoNwPATrwN2pY409t49c8QHkTia1Y
	 cNpf+jRjHYpyAFyO1N+VXDwb0VJ9uYJBTCCcnfTLozHLoZi89WlRMsA9TCLvJAHRo3
	 MwUcwiKfagfp2RlpSWucIsgf6D1PQV0w0byTiPhhazfClv7EF0LiXdFuCeEX9afYoz
	 U51AunjLLOR/dGYKo0o/jK/Cu8PZcKOTSZF1CZARanlp3JDRkTB/XT15H/VDmo70zR
	 ipIgu6R4DLr8F4mLSEPZm9YgedAJM4omhEuJNzcLa2PJL+9Iyt7nNdWiMUy45Hy9Xs
	 CKZKse0wm/hrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A3C95958A;
	Sat,  2 Jan 2027 12:05:43 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 07:04:37 -0500
Subject: [PATCH v2 2/2] selftests/mm: gup_longterm: skip unlink() when
 mkstemp() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-cat5-gup-longterm-l1-v2-2-6ad494545f7c@mailum.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891541; l=1025;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=dCIahLlOKTsqNUndC78XhfYWo1VMrNJptKF1QBGBz4o=;
 b=/UT5KUg3vobihqCTyO87g6QTjMKqthMBbZC9iQqk62Wc4QSyZehjCbULgbZvipTXQsMQ/c5Rn
 LrrmRk8befADkO8En+qHUc8Mb4sKdw1f80CyU0Ayv5k0VoOiorhZNBQ
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: o6e1fx76a9uu4pjmo6jnibg9kmruyjqu
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5E2C42000F
X-HE-Tag: 1798891545-816838
X-HE-Meta: U2FsdGVkX1+NOFGujeqb0bZBpRBuSsmVnbr+fsGaaGXSQb7FJEPnWLRbuP4nSPAVBiMOkiluqJfPUmImCPSZg0GWxWB6mdeqCRFMMGnn3tWxxEwLOFmkOcFHR11jziHQSyQx3kE7AGncu32uth7uO9h7ihwk7n3sP7VN2x58oOOF+x0kW1Uv37DiG67M/icGs7hXKiNRprbrVAsEJy+4ECleLyWRM58TYGe30HH/gMtMNFOl/JmxGnsWkxG9Ars6S/TbZmVDFK8JYKbeQ+OUNacdJiBHno9X+LKrazdVUhPDLPxf0M5Mzb1r+Vu2l1q5nRmIoWRn2jADcFasYSbB5RKuvkAhnF8LHo4yTgU5lSkp8DjzEnz+7APT8An1MthqT9UrQ9I5iZSu3G2cz5BE50ScCMyzWTr6RbSzZHmAd0o6uAc/dg8LC3+oCZ/ELnde88tcB05lLDmDaCsdYdO96gLFMnEy4rEA1VyH8jNiple8mGbT/5PwFHTXvYogzsDLTIUNso9qZdp3kld3wdL/XpYcv96FweMsd0WH2F+MaN0fHp0/XHJYgaYojow2apKV5O34bOl+ylNmqIBgY9x7hn6HOeEmbVtT4KEzhGIPm040x0ZQyEjOkD15aeTQpnTJSsdlvNRRXWZVCXohJdpXZc9RYlkhFwjsUwodLDdf+8YviDinvv44g+3g1uoTWisAOPwu3+IOz3Ixp/cN6GwlD4iQLWBuUASNfleOrqvRvMh4cHWQ4ch2XbxpqH69mnuDSaolNnjBgoj+P8JhEfnXibEzMhILG35x2W936B6hIS/CUkqzBYzeqP2YUoKH4X5IFStcoaFJJn5Nc59Y5ZaB+1PMOo37jGHNcZuMO+CL8ur5snvzNPqhOWBle+csmJtXn39wEXcV+wKWvWw5Od3sHA4AaG2ZkfJQpzPVdoMqXJIfVw/je3Cp7HIKkK9ZR/+lGQTwFvy1Ufz1jaRHG3+
 FA6omzRN
 XkxGV/mkxaxlz7C1Pc9dqhb7oLpeTCJmD3kbEgbJHvZWrHpdFSrL8YmOD5AqprrhHJIHhBsFBnWNyhk7SwtqxH8X9DlrxQVdDfQqqqZX3EZJDHUCxLmBUFNsaqGGIBuYsdnvmFce88pkPvCFcMnKEIDYWhFD8h0VbmT1F/htRXuaRRXi+69eR0BRFovjK5tuvQOBX/TVlUvXHqNDgPZPXZUyy0VVIQ1kUJdrgUsXE8zKx9+OwTXcgLz+rCdgVHIh5yIVAXH2uVFj3PwZMmBhDI8ShQ6Q7eP0CFACAVEgUv6LDlzKorvNRmWA4joQvjg9H6cAHLRni7OzYHR4itVCAqUhUfm0XslaX5Y0zKeT9RpKubr6yQfIYw0IChAu3xpCwnKf7qgmGqMqxclBsbx/jNFNhQd6KiVrxTPl4+hrbD84BzCiXMmAYwh8zb5RouQJAjp3MWXuAO738TSh2cBTCCMtf8ERtf0Y6ZA3RcBWOkBDJhSha0NEo1cprNEHopkXnFGd6uvVHg7JUBFTHSrnAOTu3oM55n+zSrcpcNhABLbjIuISghXlvLM5iFKe9ASLoxg6zsX3FZTyPNTOwSn75opPjGFTyFBx02dWS3mil8YQUzI/aH+iuxSK2dFfAmgP306/esNTyiwLJrgq/S5i57xo45WWuyvBXZZEidJpJeDx/u6khoL7oI2MkVmBEQK49oqZMx/lUxEzzDQ0mUGAyRRCDbVqJzA8LM/QUqnaj9IaSKXkVqcceL2osl76Da6kWI/+kyAb9AbZHpwwfF8Bhay6DjeeUrZTjhiR+tOMTMHBe71cH2hkjVxmDoYAAbz/ueKfN6I0jcxzlIoM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joseph Morse <still_@mailum.com>

Only call unlink() and close() when mkstemp() returns a valid file
descriptor instead of unlinking an uncreated path on failure.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/mm/gup_longterm.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index 50164e3d036717df1e86b55fcd4fbc2c03217eb5..ec9e5e00c5382a9d9bcea1909f17db2fb13a13b1 100644
--- a/tools/testing/selftests/mm/gup_longterm.c
+++ b/tools/testing/selftests/mm/gup_longterm.c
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

-- 
2.47.3



