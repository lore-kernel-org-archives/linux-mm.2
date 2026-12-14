Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4113E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZNZEpKJ
Received: by kanga.kvack.org (Postfix)
	id 253916B00EF; Mon, 14 Dec 2026 03:10:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 202816B05B1; Mon, 14 Dec 2026 03:10:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F1BC6B05B2; Mon, 14 Dec 2026 03:10:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DF6126B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:10:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7AC4E1C4469
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:10:02 +0000 (UTC)
X-FDA: 85541865444.23.4AB02F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id D2D5340010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SZNZEpKJ;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235801;
	b=yYOF55WS95nO7NM3yevIYgNZ1H+fxsUaXlCfEkkZkG4epo3GSzXroUy6oY2Wb6ZlfhdOBI
	5slcMF0KVYA/QfaZDXgeReuhL0lvYFlMpD1Z/g+lKGTGdSnTLJU3pFAms/Ig50NA8pgPjE
	8KTwFxIVBxDTnbReOeXGVbOh5yhMs/E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235801;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mTFJ+J+ZyWivdZ43gW9pqjiaXipUZNrEBBifrTsaAms=;
	b=1o2sQd8J6e4vteotRWgMTjS7P50bDnzdhj8HTEd4eb9k03rL79tMXKtSVBo1HartfP25cu
	2e6auJrLKLb12qw6RNWs+9DW/rZEpb7246Nnc0qkTR1O1eXy2TymrxM8COnEjfZE+PKfE0
	9tyEkvw8HpJ04h34QJjnW/z35QemjgU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SZNZEpKJ;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00AA3405FC;
	Mon, 14 Dec 2026 08:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C071F00936;
	Mon, 14 Dec 2026 08:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235799;
	bh=mTFJ+J+ZyWivdZ43gW9pqjiaXipUZNrEBBifrTsaAms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SZNZEpKJ61xS0IoaeeBqLoGU7hUhvh7humqmakwIChf4QGGVORpI+kypvQTSpGm0Q
	 ZVEvCUovkX+UQD8lEVLzDfrv9fFMAezx2NPu42Asg69GYY88YPPl4AgdEXBpEUFgyR
	 3L4NkXcH4c0/ytLZBMM2uFvo3Kki0Yc+1m89kKpPeMbfpylhzUQ26ZTLls6WYV/xD6
	 QOAI6gBKu5kboC5ldh7uIHuo8j4w9DECX4LPhHM2QL/45Uw58469C8uBueaHjTTsNw
	 epAmfdxjMX4lcKsYWXa794q9fN1j7bC6JFuvkKYhUh3yWSH7NngD3AzERXyfblFbvp
	 ZLAjjOmOECEeA==
Date: Mon, 14 Dec 2026 10:09:53 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"Pavel V. Panteleev" <panteleev_p@mcst.ru>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 4/5] selftests/mm: test UFFDIO_ZEROPAGE on a uffd-wp
 marker
Message-ID: <ax-kUZ8Jnem6zNZn@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.4@linux-foundation.org>
X-Stat-Signature: dipktwtjjnfy3baid3ucfftssqydzrqd
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D2D5340010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797235800-135680
X-HE-Meta: U2FsdGVkX18VZw9a1UD07IaZZF/wOmF4iRBI+EDwuvIhu8ALOaaV4hr+5Tf55n8i48o84IX12IYTSKWD9tpdTm/APHfdEk+LPWA/gSWVzDMeRWRnxGe4/6wC7F7Fa2T+7Opu9RPs7PcQpf8n7bjJwlV3CS/dzEfIEWc/C28qeVaW3swqF41rzBjS5PwXV/nrUhuL8jAf9dxqhJqCVGw6BXlbvRNhQoAOo/iVWWqTaLZjKGi0QQcSSFZTzwmGgd+4x4I7gR5mFHKeuKVt0nZ0hiItAbYiTIHIXoM8wOrSTDa1NW5FHYt1DEC+FY57ROFk8ZHzCQqKqmTYtS/qgLpoJXHlNoXqCS1wf9g6+vfpQpVCr5u7JGmOduWJ56drZ+n/zBk5JPQKwJ3JDoXtYNbR1x6+OFUjl1RBXc02rslFPb8Hsq6WHVR8XPlEIxvyyuQGg4+eCs/8DbBKERuu65HQUmbxXzb4IEsKPK9uAu7jRi6XOpsca6xD18P4rSdldBpyu7VE2J5gMA+pOxPnio/4DFKZvQdME9eZM8y80k1kEPcPdqKZ84zJCFcjNFg4O2scxntgwGDiOtSZJKMyXICUJMNt4qnzi7U0LRsQ9dU17J7rpWCIUfeF2EJdL3oXvH0WOQcXG3IOim3C2JXnJwYFsCin8DKH3RVRhs3EBvHlXZziRt5+oWjyIszbGwf5W5Pi1aZAp80FuRvJnE0ijbdoaYz/MptsDSZ26GoCmCII7ZrBEsWWotSJgqRwydvx9YZKVSMcEySJBNEzquXl7C3dMqlVioeE93CgUldXbZRoQ2WIsk3a8KZ6D9OucIQ8nRAtyH02b4XYCvBdLT+lqIE6ZEkotMzXKF2bB+SQ+iRUvvSg/XWGjtVyHRZaVNWb7g8+a47A5cW3gwYW9PSu7+2up2P14N7i0Eg1ku5gfPMsSdwePeUxBsEEqeu+h3yeoO/5zribHnKuDwnPd4a0uh2
 2mZVBX/c
 rG/zTzKsUlxe57LPFqGMP4HSxADPMX49p8Fx+iW/jbhhUfslJ7K72Duk549TUAh3Vd3YPjaUMIicTS1W0UATqqa+TYLFM6O8vacH6cnUvt17ws7agAyXpkBMwJEMdsIgocGGWCs46jPvB28FK3jIfuJQKH0luqOsrAOrk8dtsqzHV++VlBkkZCizisLIeYNwCw7+g4iNRN5GlhWEqwx02akxu6eriK+kLm9wqPlSb/cMZx9HGgRvPA8d6cmU1hIyz61ioYo8mZYrmZRht7K27QFtJZnRWrPg2gCsp79loq7KCEA2gCvfdCy1pUUrmMrly7MeNqYXOakcsuiQab71yTusaIabMmh/r3y9+ohsVOoS3B7j5V3KT2ebP7meMI23bIT87KLsMILMqsdbOKQBzRXnjhFcMM/bvIIu98SgjVgDZRXoGDYq5Elx5JomyO+dZFfZS6+7pXdrPmbKdbztBz8KEifRbcOKZQdOD3Zc3Srq5R6WTeCwLsIFlXAZ0xwWR479MRKtFA0ta0NtXMOZvGA04hk2AYDskC5idjiQBh4cj8bRhI12dmqnNsM7PgcD27NbiYpFcLxq4MV2tnLt+ezd0Kil3GUv2oLHOeRnTRUHtVTc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:09:46PM -0800, Andrew Morton wrote:
> Add wp-marker-zeropage to uffd-unit-tests.  On a range registered
> MISSING|WP it write-protects an unpopulated page, which leaves a uffd-wp
> marker, then resolves it with UFFDIO_ZEROPAGE as a monitor would for a
> MISSING fault there.  The ioctl must succeed, the page must read as zero
> and pagemap must still show it write-protected.
> 
> It runs on anonymous memory with UFFD_FEATURE_WP_UNPOPULATED.  Without
> "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" it fails with
> -EEXIST.

Shouldn't "userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker" come
before this?
 
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

