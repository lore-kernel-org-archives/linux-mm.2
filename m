Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB9AA606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnyOgGTD
Received: by kanga.kvack.org (Postfix)
	id 553186B05B4; Mon, 30 Nov 2026 10:22:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52A456B05B5; Mon, 30 Nov 2026 10:22:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 440E56B05B6; Mon, 30 Nov 2026 10:22:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CC2756B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:22:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1E24AA0AF0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:54 +0000 (UTC)
X-FDA: 85492153068.18.1B38A0A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 715488000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:22:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VnyOgGTD;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052172;
	b=ciYeu0xsu1bZBLT6ZGz5zdEIKmdTg5Xe6kS1DtmV7JTDxWjJFliy2Yrj6tHhZlEzUgW3xO
	TISbd1FhJ0SiO2MSSiyv+7JPTBlGGZUspB6yCw0SuqM7vJXUBsc9qQ/r6LbMnUmF5KtXS1
	wfFajAaoSqdtH/2OFLJgkKL2GOEFXpg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=ZXNqpcRehRA8mt4rW+abMusuVSh/n5WyTLs71fCaBAnlP5ozyOe4iQzKupg6rQYNIr4xf3
	aflm/YClOTZhrsYegHnnSIKaMA9sW8MDurmofACIXUEYAYSd/SM+u11hA4nbHj/V8a4Uyz
	wKEHtvH9KTkKkuIwdRx3cQrw3HRpEZQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VnyOgGTD;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C089C44DCF;
	Mon, 30 Nov 2026 15:22:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61C51F0089F;
	Mon, 30 Nov 2026 15:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052171;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VnyOgGTDfaovBOo+SdCWTsSsulPbhzXKYfXxeHICiwoT+f+mnCnc2u8mikdfjsSRO
	 8/1RPr3IY1H6MP2suJCmGqf6p1WNXkxvuufWHTpyemqb3MIITmw6lNLx+DenjZgIso
	 yAqM+//Vhd7b3UkeJz7yfEvvc00qXWI14eOG8JA9SOQV78Vx2E8l2U/nw9lUXeLkz4
	 pgn7S9J+BT+PP3AhWFeUuzTIxEcqom21ceTvPw/rbvMSpVngXeXA+kDJd9aRu8xA71
	 7xFX/cDX7NxsDNQ3eF8wxgBC7LZfUBCJY42yvzQFZpPUIPCLiWEQMYyiUIeyfCv9gW
	 NtbgJsGRXViDg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Mon, 30 Nov 2026 07:22:41 -0800
Message-ID: <20261130152242.90137-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130152242.90137-1-sj@kernel.org>
References: <20261130152242.90137-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 715488000D
X-Stat-Signature: nis81x1sfpdgj14mpqocjohbswg7p387
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796052172-379106
X-HE-Meta: U2FsdGVkX1/xixMy/7EkUrweDwTRUrjA8CkMYjqIkxbXcXk9BTnGeqnGD303ltUmFIubRfPC0pWyDxRhPtNLk4LaMbawVH9FSCfHenIG/kx6ZFeCdKC2vfVcXykO0emogJnnSLHycbmX1u4UVcH/vZTYFraTs5NMfne3b5d2cSlQ2BF160umxDMW9rEsU6GHcoZW2wd93hYI/P+677uop9W5WFMuM1YeVx04QbLwiXfku4PIfm8fi+uzp3zcjKXet8CrKT7i/t7shd1WptYWgwelZGm/4hGDgU0SAIbAPHEUWnZ99w56vNCgXccfCeDZ0+9DcHHQm9QtVv2R16pAkXZZGbBkrV5NZJBwzvZCp8UJCQEp0M+Dr1pQRmfnCJqgTz6jyqbiEJliO9QGyubwL4nxDJOcvXei71+Ka6qWeeOvxumJnpT5zsfUEfa9OwGnn9X/Ek8iexqa8hODD0FEcHj/w/qlX0L5oQ5YnwF+qdASPrcH1TTWU/jHnMkmEZ9sWp2hisGORQNeObau/YGXxF4ko+slWKx3xhPXHZfpEAVC4tYNOkHcgq5Mc7Ce+GfjCqM2//Iz5ovthfNhXGF1PX8Gc6ljNTBzgjKTo1s4rcjwdeIuh9M6RofGhZv7to2D1qQA4E56lVBGGnn/EnVHag3EotMUxucIlaYmutEyrwvUIYaFaw8DnFJbDKc6xalQXnzxhQY3YRgFfVL2qIa2vcx72S+GayafUMkqbOD0T/cSaxxGVNCPbO/l6r9z5iY4thSvDN5L5vGOUQc14TJbRQVK5xnTDi57I92M4tnoV6oow7NKNJ6ZKVd/ol64RguqFWagqnIOIw42W8YLfH76UB5tecbwmLpThV2pdafmEZPIYPF5gkw0k4sJ/8eU6Az9fqqLAnet/fIDx7njU7DekjOFG3sp5zH5H0Y1SPBfRpcl4ePHsW31cA66wjOX9QvTo8LHBCah9VttZk54Ivx
 8uylryhX
 y2DoZN1dht+I08iFVz37qAC2gOUTbi3vWqGp6m+2rLU87WBiZ2+9fE9sGOuts+vnMv/r9MsO7saLNuhRYl+I7lr42SNAcP/TVrh3x1Ao8WXKDmuBQUr1uwQvRhIqoLWxQUBGwUi1j4gFpKgKPkYkHLKNiyvmV97LYOJBb3lTspG4ABxhxKXgCg2JsJB925uSsL0D3xIYlUapTdMYdZm9GLafAqwuf+ZT3g/SKSLM0iADKyhjEOrgWm/GmpBWhYgKSqQ2YjPZAW0cfKpEabh4CQyN/G+V/sv76Eakgiiixgmo/FdyLOv64r92Lti745OG9igD2EwMvWVPD4IytZuLNxbPLQdDOrLUhCGhwzItMtQEXW3r/a12Q7jDucntsfhjxmKdHlMtfb4zlFi+OYzaXdCrdrLVQPwX/c1fiUwqjbcn91D3nKzzYCmqXkAOvQOrYkVrFOi/9zZlR/MMb/RAOQdv/aMyGDYOUX4IYSszlhqgzkMLS8KxrW1Wyb4mRn9OO7Ap2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota goal type node_eligible_mem_bp quota was accounting for
regions that were eligible by only the DAMOS access pattern.  The
behavior is now changed to also account for DAMOS core filters.  Update
the document to cover the new behavior.

Signed-off-by: SJ Park <sj@kernel.org>
---
 Documentation/mm/damon/design.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..5d383fb7ba4c 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme action eligible memory ratio of a node in bp
+  (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
-- 
2.47.3

