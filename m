Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3F6A606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qnh1DvU4
Received: by kanga.kvack.org (Postfix)
	id 4F0926B05C9; Wed,  2 Dec 2026 20:26:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47C106B05CA; Wed,  2 Dec 2026 20:26:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CD9C6B05CB; Wed,  2 Dec 2026 20:26:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0DDA16B05C9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:26:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 864C012055A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:10 +0000 (UTC)
X-FDA: 85500930900.30.3973468
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1BF64180009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:08 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qnh1DvU4;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261169;
	b=cqVE6N6DLMGz50aJ5hVv42q6VDGZRVTGoQK0jMMGfGe8XcEAOqEoKXCghCH9LOG8MHsYtc
	beGaZdOiOH9UvZtJ7lfPcN6n/zTTUW3EwaM7yumZVSyz2s7aBSv+07+C16noNbe93mk8AI
	rPsRXoku7DU/KqDoNbJs/A5sSrpX42E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261169;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=V0l5rVRfmujIZXvF8UH31nZj2TtrpAKI/75IEnZIqJ0=;
	b=Rr7e06c9sXGx1aO14rGmahzaSPSf4uLiej2G2/iqpWONr6j/3Fk4C/4pS5B0RcFTqueYza
	Zr6NVei4YKvuJ9EJCgfJ5znAsfL40JwkDYy5kQyR8nxJeIxxz+zlpOu5yWvTP7MwBeZ0yo
	EPNHs9Q6wew+CkUZRhXMs+BS8nJTSg8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qnh1DvU4;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7285242A87;
	Thu,  3 Dec 2026 01:26:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DE91F000C1;
	Thu,  3 Dec 2026 01:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796261168;
	bh=V0l5rVRfmujIZXvF8UH31nZj2TtrpAKI/75IEnZIqJ0=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=qnh1DvU4kI/GkmqbwxBbB8Yw+wUSSUdaGRLcZ3Sh8q0aO/EsIzsytMV/4tqnA9aNz
	 4HmDKUrg96ngFqeR0dC0JPo+oM56KKZn5YtAcm5qri4wFZyqqUVab2e1RFd+GIQwtQ
	 M2VuujjNYgV4yHsPdbjdW8GLDFy0HFYrP4TApgt8=
Date: Wed, 02 Dec 2026 17:26:07 -0800
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Qian Xiao <heyheyco@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <b0bf98a720f546f69ae25ce7a9ebf702.3@linux-foundation.org>
In-Reply-To: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
References: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
Subject: [PATCH 3/3] xarray: keep advancing after a concurrent sibling store
X-Stat-Signature: w9hc8u855so5ru19hf8dqtcm5edm77sz
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1BF64180009
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796261168-431676
X-HE-Meta: U2FsdGVkX19qeFzwS8BD6oyIUadMK/suCx1zPcczHb/VAaxN+MsuNhl/VCFKJ4HGYnEh+GD6EP05eG/ybOd0nH0NH9fXCiIhTEISpv7dGCskfznRBMlol7XLpB99E+jsETE1tAi7X6MbXFZgGEsTXuL6WBN/EdR3BGoapSwo4qXojv8lato+AbP9lYiBjZg+dvrfmnNxlPPIOT55/+U0/DI52aiNGoNA7zAe+L/Lj2o5XJ/zaLsh4x51XCJ/dlo5fevd4o8DYmXhcwfrmXLHg8WUFQjJRLidH7YWJXiPgAzNGyezoHO4RMDHlOn5lhByzvNvAfZauKkXu7VbiEHTKSm0bhPLCMjPOgv4L7FBam0gov39ASq7WTS/+AlfzGrg5qCJXolOREcKJdbq4xqv2lYv26Ak35zIN7HLVwJUSrTe0C0W3aHJXSW9+u6HTxHs/gmwMm5HpeMWqRaqjo/sOAI0KhGV3V5jBIlRpoPiN1LM4RS1AeV3jSDTQrA7vdLiEESD6H8lXlVLJQnH8h8Y57PsLERJ28PW4Arf4kSj9rLHySpkcC17gwKw/OGV9ajgEYdsw4KapRV8ZpCPi1+LWFnbT2oNiMDNdmC/htDNDiL9f9EJxj7WaxbQtBc5Re1POOZOqxZIjsZONXjwDWNW3mLP8b5n9veB5yP1Sww9Z36J4EB+Z6OJmGhEmvRJlCllSQvBIBvHV1WSdCY3Bl9cyQS4bnmXrHAMAN28VMdleVNnwVb42QeKrhM7BFehEmyBSmleVNZZeH2AaEXbDd/gTD+V8da5lBmoxV8suZrBzLidjdVZKc88EBYQhFaDKG/gT2Th73X22J/F/sechFkwT7tohrrnIMbSdS2PJF/yML+nOL7IutQsNjN8CGhhxrpybwGLOn+5l/ywczj9iHH3wgrKVzd2FomtnAM4h6p53pNv+XaMu+9NLNRoUxhPJ+ybkpusGaPUYrDBvm7DRAB
 Ac4IXj1Z
 8tv1vLy+V/T8KgFUQvgNnBjRQdhtUPS2Gux10523jZFPCjFx9b5dVgyJyLgBdoB20Dftnzf9Rxp+szv/+cSr2CDqIevkpgaO0MgE+5Z2QtT0DiDw3FTopCcA8LYVUEEzDS4zRM3TTu33jtKt/hDNevsXPmIjZfPFdOX5Oy94G2+JODagQuZSdqN6ZHchopmAGRxA/RSywAjIM4OWmE5U5W5QF10hphc2T6+Th/Ysjp/qlFFBRcKnQggw2jU5aX4JICPWreBEon5u73nTKcfcidtpT3vd5BBYzgegJWvKRLvPyBMJuI0YSVu0yYDPJegdKInjkP7iibvuYt0+dPOnTZ7g6/2vFxtGHC6hUtoGJI5Ao4EREr+OzXQmsH2xD5dDaH0HXabHIKYtv4wa0GUU31iwHSm5sEFIq3cisuwdffszPQieG8NRrhnLfKjiAiib9al5TMXCWNlflvkCzTFsrEiX+kekzQ4WnX4SP7ZSWyPnujyShTYp3gTpBPa61EdMhPlIoqI+BT9D00KOk9lAp/kMggP2WutN33ho6YLvxAyFa70UUKvK5AcwDdIPG4FlAkAeFwROF0/ioXmiyjyEmsXNMsA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

An RCU reader in xas_find_marked() can select a marked slot and move
xa_index to it.  A concurrent multi-index store can then replace that slot
with a sibling.  The reader sees the sibling, loops, and resolves it to
its canonical slot.  That leaves xa_offset behind xa_index and can return
an entry already passed.  xa_find_after() can mistake the result for a
sibling of its starting entry and skip it.

Once the search has selected a later marked slot, keep advancing when that
slot has become a sibling.  The next search starts after the slot already
reached instead of resolving it to a lower canonical slot.  RCU iteration
may miss an entry changed concurrently, but must not move its cursor
backwards or repeatedly return an old entry.

Link: https://lore.kernel.org/r/20261127222110.3755894-1-heyheyco@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <sashiko-bot@kernel.org>
Closes: <https://lore.kernel.org/sashiko-outbox-239089@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Qian Xiao <heyheyco@gmail.com>

 lib/xarray.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/lib/xarray.c~xarray-fix-index-jumping-backwards-in-xas_find_marked-fix
+++ a/lib/xarray.c
@@ -1544,8 +1544,10 @@ void *xas_find_marked(struct xa_state *x
 		entry = xa_entry(xas->xa, xas->xa_node, xas->xa_offset);
 		if (!entry && !(xa_track_free(xas->xa) && mark == XA_FREE_MARK))
 			continue;
-		if (xa_is_sibling(entry))
+		if (xa_is_sibling(entry)) {
+			advance = true;
 			continue;
+		}
 		if (!xa_is_node(entry))
 			return entry;
 		if (xas->xa_offset != get_offset(xas->xa_index, xas->xa_node))
_

