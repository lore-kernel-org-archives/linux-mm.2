Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5CC6606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFixi446
Received: by kanga.kvack.org (Postfix)
	id 86AAB6B05B1; Sun, 13 Dec 2026 04:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F4E16B05B4; Sun, 13 Dec 2026 04:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E5326B05B5; Sun, 13 Dec 2026 04:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F16E66B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:39:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 66681804EE
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
X-FDA: 85538463150.26.7BAE242
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id B9435160009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:39:53 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFixi446;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797154793;
	b=Y65YQeGcDL+lHTKlXaUEv5PZpBzvMYDX//TUmisZ2wKxeY3l53YP7iiF3KkZMBlPu4KmeB
	N0K94LSyl9V1HXd8WiVAOhTNvlw9qjbq8a7v9NEJzHsm8Pg5g9zAD/aiR9LlNuRKtUK2Hp
	cVeSfHLlf5eNZ00IzzqTDOSieOmhuo0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797154793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=NPyQHBupX8210xRjK6vj4qyzYiwX2xIw0XIpUq3wT4Y=;
	b=r6YensbwFOFAKqXL9wwU7yoMv+nPpPaStUQJE05cgQx/FPrWSn+YTGmvWk8iWOPMsnunDS
	+xbIHTLLx4z8wpqkMt6CZeMH80c5zN4xkhY5RI0DOpQeIO/M2nL479kpj0JITBTDsYKd+A
	Yl2/8qxyUnapoLGDAftEw086zkH4B5I=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nFixi446;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EBE9A4412F;
	Sun, 13 Dec 2026 09:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4071F01562;
	Sun, 13 Dec 2026 09:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154792;
	bh=NPyQHBupX8210xRjK6vj4qyzYiwX2xIw0XIpUq3wT4Y=;
	h=From:Subject:Date:To:Cc;
	b=nFixi4460+Q0+m2byue8X922SBsIh4CJTBGjb7iRVMeQOVU4SUAPqBdk/9YbvwYzP
	 S6GXAyu5vxda+9BYF2iYBWZpWJDVNlq8lCVcN3URvt98O2xNv2QOgZyQccyLBrUVED
	 5BNOf3vViWJGMRRKsb2iZeQUBBze3egl5eoMcOzm7gsrvD99R5n5KcFDKbqGdLMOXr
	 83ei5oxU3qPCfjEstzBaH99Pp3sYMFRrAhzuwG9JG+9675QT8TCgkHcaxTKZtwV65f
	 tT/zM9ouuai89z0aJMdmSPyBa+9uyqTML42buVBnyexmnej9vfnoFdCOOhle3xNz57
	 HEC9pwRAbZ36w==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
Date: Sun, 13 Dec 2026 11:39:47 +0200
Message-Id: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAwFr1J5jQXJohVcBbHIx6FBcoLifpCq3
 p2kXc7TzNtAqEQSeHQbFFqixJwqqEsHbjTpTRh9ZdA33SutNIb4I8E5BI+cF8L+PlijzOB9sFC
 rb6FDqdHzdbLM9kNuajfNsEYIbTHJjW1izhNfmTHRCvv+B1x/4VWSAAAA
X-Change-ID: 20261212-fixes-uffd-move-697ba1a7ddfb
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bbnfheordnx8imregyodys3neqe31kfc
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B9435160009
X-HE-Tag: 1797154793-208609
X-HE-Meta: U2FsdGVkX19FSJlhhTqPmwf7grS2arHkgiQB7kn9WBsUKj/9buJHvNgG+5VZBtAO9nK1/HT5nAPjqGlwYzDH21SuU2Sb1jgE2A9RRXHhG58ybFJ9NWtIRwZpue6LHel/OOoIIATzbftW6t2sJ75JoQeq/C+XFjv7YEZXQLvRI0E6L58IkZzC3K28+okDZ54YUbJa6i3eQc9609knPHrblzuvtbLkBV31AHl/xC0HJiSuT6J8SUQhSkFsKXeVq2OloXQDSoymAAYAAeiGdoLxgxfPMwS5Y5R7pKDV40dgX/inObm9j8dPeFGYOtK7O63kKv40eYJztEjBGvLRp+aGWjFPbyR4QNufRqfDM3k/fB2m1kSsU3DIMWrWJyPVYZQb2TsEA2qlENfFZbnHcSqAt/7pcuA/9tZJzx8rvc0eGO0VfhDbPZv13dAz4F+bqeKqCQbOeKG4Z/ZOM/eWHGa9hYX5VTUl/jgb7B0N0sXuj0Aa72nJsuY5ZHKDyDeZT9iiFyCmeV9I0b4CLtUQxtPMtz4RWr4vL4I6EpV2qGUcBB5WDY7j93631HH/odjzbp+rBzErVEG1e+B7H7H81MFF2mJCT+eYTqYjE5Xg22zuB9L42qRfrZhKQUVGGNUw8n+Z3tNjxIe7RqmJKZDZdPGNQyDcC0SR83yAm0/HrKmdegcfNI+RYLtZ8J/yh01lOwEjZCe+FMKeI7pbFx4tiXgt+y8oYoqpHuJAgXsXRgkCvDWjZznXuBHUW3U+/YEld2UT2ot21FlINBReodnzpaajAtQcGyIq6UMxXPBf8yvsbkVa5Hte1Ge6q5jN1DL5Hi696wMCvGpdfA+cOPJpyURprNBUHgKVdyN4wLqJ7tQngYTw7WoquwaDtaHojlq75+KVIKk/6ARgj0+Z3Y1A+wdTlhGKFRpZFPi5ZYAQVyfANnvB1hkTiOnlHE1mTD9ARvHOKhiOybxf8yIzi1+vqcn
 x3JMWJ6t
 rkzu6D+qJ4Um9v7t25MZYIcTNPO5gVJJYyoMyHtMN1i+U2k95jbhXf9iQdoo6ZneOyz8TemxBQ0WL5BoqsDirTwJisw2gjGsBWeUwSf4o+L8jh0dn3T0PsiOtaMWe93fdgjR1lv8gIFS6PY2GGzUjzEOSbH8x0ONrepNN2fGS3m1cjvvvNL5MCXZWqZr7IUS6wIqRMX2gxJoPC4r1F48e+XMQ1AR9grFzDvrcQVhHj9cUN4iPfaZXSTev/ZyeFR6fjbqU8DcipdV4l4pEJ6JM6wq6H6f+c3XrPHFOkaKywwuU4SwyOVqWI33ENCALi7dQ2Qh3D7WcmwyhuL3rE0zwJaUnIpTi+AbfEUnpoHF0HULFfQY/fDc7MWNVVD8+yfTDI3uURFZp19xsA3K+nUcbs+ELeafooKsq6nrjpBWUk442nECJWntOTDXV6fZHj3BMCebUXHdjxfsyuJpCTRuq4sfL9ebGlyJDpGXobXxv6kK5ZyCqvljb3jHtYunZM2Ynpkg6LxAMNwEUbBw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are fixes for two UFFDIO_MOVE bugs reported by sashiko.

The first patch stops marking moved THPs dirty, so a THP freed with
MADV_FREE stays lazyfree after the move.

The second makes UFFDIO_MOVE treat uffd-wp markers in empty PTEs as
holes, so moving a write-protected range with holes doesn't fail with
-EFAULT.

Both fall into the category of

- Doctor, it hurts when I do this
- Then don't do that

but since they fix something userspace could trigger and the fixes are
simple, I think it's worth taking them.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Mike Rapoport (Microsoft) (2):
      userfaultfd: keep clean THPs clean in UFFDIO_MOVE
      userfaultfd: move write-protected holes like holes in UFFDIO_MOVE

 mm/huge_memory.c | 5 +++--
 mm/userfaultfd.c | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)
---
base-commit: 1bfff9916632e78274678a161cd701e73af2957a
change-id: 20261212-fixes-uffd-move-697ba1a7ddfb

--
Sincerely yours,
Mike.


