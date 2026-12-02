Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3771C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kezCpvGs
Received: by kanga.kvack.org (Postfix)
	id 4FF676B05BA; Wed,  2 Dec 2026 10:40:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D7236B05C5; Wed,  2 Dec 2026 10:40:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EDF56B05F5; Wed,  2 Dec 2026 10:40:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D7CE36B05BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:40:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 74DAB1203A2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:40:49 +0000 (UTC)
X-FDA: 85499455818.04.F32A76F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id D8682180012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:40:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kezCpvGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796226048;
	b=Oe2XvHzqTCdJ7glyrb2nYosDsOpUagSOrfN/J69vyRJ7z27sYrCWDI7sSxsFJGQaLZ9ntG
	yh+NFfyYTJzkQdbfWTvq5pcJncY6vWBSO0c7QSURESOASlMdN1G6b7K7wzHY1Vyg9anNZ7
	rVQmoWG3jbN4LOgBA+Eq+eutpkqtHyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796226048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rBoVlKGOXNM48MCM03INf7VmfV9s81M/bOp2WX+HuWE=;
	b=MaFlc690SLUdI7y23+aayLp1vp7zVdvSC41V5FFYG4USN+SUuffUCFCLQXgbz0Q6Encb7S
	nhx72ApGBoOmwueh797Xf8+5egCTvvN2Sc5Uomem0ykbjlwsKaUZrivbLtJWQlwvYHW4gh
	oPNc9TSzBjTkcWLh49Mf/naTCepsxqE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kezCpvGs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 081404149A;
	Wed,  2 Dec 2026 15:40:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D2E1F00893;
	Wed,  2 Dec 2026 15:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226046;
	bh=rBoVlKGOXNM48MCM03INf7VmfV9s81M/bOp2WX+HuWE=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=kezCpvGsJCkurLGrZ71cSxok4AcURFLClV6xhm3BqFbuK4SCsAp261TlkbwMtWRqP
	 27A4l09naqkNlhKvzHb9AAjn+8vVHIpNYqnEILkXdq+rRsFuh1Ka+KEl8eG++SEFC5
	 6+5dPsbzjpxI4itL3rGX28DpRaBJfmRbHGhSN9WyYbkwwHKGpqKWgKJLKS00TcwHtr
	 wWN/rMxEoIV0wAlotHk/kP0Ljc77HV6kq/NcmTOQ6BRRNjimZkEF+Q3DnexW9lFxrb
	 XnpxzRQieGwV/6Hgb81gtylmcMrBNa86Eh5hT9y4KfSPhAhrj52VuD0qPLCrrzaODo
	 5ZV0hPmPMTzow==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, 
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, 
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, 
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
 joshua.hahnjy@gmail.com, matthew.brost@intel.com, 
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
 shakeel.butt@linux.dev, kernel-team@meta.com, 
 Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
Subject: Re: (subset) [PATCH 0/4] mm: drop folios under writeback on
 POSIX_FADV_DONTNEED
Message-Id: <179622603887.8228.3064886940483835054.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:40:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: 1timddy8bqanikimwrhrb5auh56mw7x1
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D8682180012
X-HE-Tag: 1796226047-417388
X-HE-Meta: U2FsdGVkX1/kqNJ4OHx9yaG6S1QRgT7ewc9q4Why3W5PkzQJJS2kPRzRkmfQttVBfrldYUvWHg0cqxu5XZQC20b46Wk10YbuhQN8M+lgu0Ok5s6XauEqzY3kO1ounTUdk7ngip++QcOjHG0ZCXwy7mA7Jpl7jeWeOXRyIplr23yGtEvSS0rsjIyhwYSZf3mPAUyhHS3vs8mKWVOSDxDiNgcazZAA+sNZOg/t5HdPi1QY8p+oZNCWND5UyDwcOPc9MJ0GI4SkrELTl1DUdE6gQm2Fgu3iZdDqRFNIBMMGanDNpQVRVDjnP8nkQH+AwJrrcio0UfKMcqtil5fvzffzV0HTixaQdT2/IjRydY0kjwEyzWJFWLjQ+md8EugiyNmcww3wJsVRw43o4O/8xzKnXauNKp8dRVrOsEvk+NF4Duv033N1PFTNCSRsecBay3SjuOb62nTRCG0dQzorSB3jwn4isxLcUHM3Gh3L0l1XgHPV/inBy6acNJCMc2Jw8Sa4C9tggP39tcCMFFaPc2rp5t9uECyxo2zYWJ6Z5ZGk/FxUeR2wWkqlIzmZJr0NtcSc+8JjOjMZjbA9nXTKOieiIhU4Lnpwe4uvKrmBjMPdT1sJ7eFRACEzUzZE7wne23Kp5BdlaQZyxJYjyOTMSr96WJNeLst+k1WYjzmQerUZyd49yqx7F/A6anPp9UkPwnLHm5ixqpgnCatax3vyzITDmJ9IFHVc7OaErBU9r78+7cTSei2qvu8pDySHUVhWsDIYU3cX5bxrgpx/8BPqH5hE1aAUomw3904mEwK5XD6opzoe2Hm4alVXeEvDa5we/1FrzMoEFOAoPdBXM3hZCR3L6AqkhR4evboQMoQ6Kc/UVhMhDtvuFPzYKLdXMU6fV2HZnG0n6AkJUIfmv88gXXIMzIwWw/i8Xv6xgQgsZU16GBzwmBw5PfzuMf2QRgTL5Wu1SOQo4v4J5+itcCAOWwP
 ns9bbsKj
 Iwaj0tjtRzjdnW3Jn6wUmLvwAeUsO/QwnNf3qR/CXgBQvu7PSUxDB+2ZAU+3xDtarMscVi4WbbwAtkPdF3h4+uJ3SfxuS6x8fPFXvZl9+2ZHMi5P+nDpn0yeHlFwHUg9ACpUXTHehmNi7WVnJlCChofIVWADwOBl3CKgV3HZqASzY8kjMjgcH7D9wJR5JNZ3UhMV1CA/x7enmMXe6KEg5GMj91xDHLxBvmI1kercLorc3GX8FFpUYHIQLyVQuhEHuUKieKl/PzXbcuYGfRrCnC7EB8Y+ZPXEvTKhKKvtuEaulxX86ZBJLyl/6uorJwb2hhXAz4Z6h0rqxcE0IgP+vmRsLrZxc7tLE7MPR6qPWprr8Ujw3rob/wtpgng2rfAABDLSUeiiVrOFgzpVvI4b47ZrFzTXITUSy9Zm/hZnA/4ifF+iISlFylcmKl3P1U15OA2mMfhsSHMmjyP9rHO80f3yaf5pjuyJaxMlgAry7bsYG2KrxAJCSeci4nXIL3xChO0DCtH21iltuQLlIszcsFwUUnrS/xWYmCbKel9bM/dxf42Tq+xDQ0bqwziXHOlfqAAccxear71d2+U7vOEDZ7JsT+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 06:24:35 -0800, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on the dirty folios in the range
> without waiting for it, then invalidates what it can and skips folios
> under writeback. With small folios most bios complete while DONTNEED is
> still invalidating. With large folios on XFS a single bio can carry
> hundreds of megabytes, none of which leaves writeback until all of it
> completes, so DONTNEED right after writing a new 256 MiB file leaves all
> of it cached.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: migrate-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/4] mm/migrate: preserve PG_dropbehind across folio migration
      https://git.kernel.org/mm/core/c/282fe7c7

-- 
Cheers,

David


