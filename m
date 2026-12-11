Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32A5E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAhW7sc5
Received: by kanga.kvack.org (Postfix)
	id 3532A6B05BE; Thu, 10 Dec 2026 22:26:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28F136B05BF; Thu, 10 Dec 2026 22:26:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17DF66B05C0; Thu, 10 Dec 2026 22:26:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CDF9C6B05BE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 35E041A089E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:36 +0000 (UTC)
X-FDA: 85530264792.21.B7EA6E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 90AF21C0002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:34 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAhW7sc5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959594;
	b=tqTJt3OTjRqjCgg/wxaVIVoCbU62F2GogyUORACjSk0XInWQOELhTf21pECkX5jsxmfu/4
	1gwLY4HUhcX6jQKfq2eHYzGdah3avuzGIGsApg52Usi0T6oCPZCSHVLXV7oK97uX5WTzOZ
	5pBkuIEYAMf4976BGg8iiyjUeklGDZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959594;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Oj4DX+fLz+QK06nQLu5ymWx1Oswcw5nhR9IpGE61xg=;
	b=iSt0Nysv2eTImk1ZmPKrEnsHkR82RpTSBW+H5R9XK8Y03nhSDrcXBOvYbdzg6OLYleK6Xv
	dFyTv+gFyi4LHuHX0vSk3KyXuae0AShs69zk7yOyrsStXRDd7fmBcqKKe9IeY1Oek82juY
	LOM+lWHMAX6CupR1WD+LRxqI5p51PBU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aAhW7sc5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 284EB6134A;
	Fri, 11 Dec 2026 03:26:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214931F0092B;
	Fri, 11 Dec 2026 03:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959593;
	bh=+Oj4DX+fLz+QK06nQLu5ymWx1Oswcw5nhR9IpGE61xg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aAhW7sc5s30W3qj69mO0RwvQdYU3OR+1hbjUlScmPyNXk5X31Wc8noySYi6uR3h0x
	 dAuAdS2NvTdhpjdUT12722m5VNYFhQFXazgT96yHkIaBHez1+20FDpLd2YPW89kpoJ
	 PjE67hYWC+eeRGPaIBB27hACMQmGShmCXQ9hlcUqdoHf1/BKZ+ku5ydslc2bCsOS3i
	 beZY8vCYRuxLBFt7mTpFGvjHZEakA3akaTGoJjRW8baZDLKqBBPJg9e98/G3tVls3r
	 5oHIhg/Wf1bwBhSgLAvuOjWMuihZKNhKzuiakn3kRel4xdtLIimZy0ZdMpBfLUWZM+
	 ejvoOkm7B6iUw==
Message-ID: <sashiko-outbox-262502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 18/18] selftests/mm: Add HVO pmd-split fault
 injection tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-19-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-19-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:32 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: mxtgyr1hp83y8dspbn95dcawhsjb6upp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 90AF21C0002
X-HE-Tag: 1796959594-504173
X-HE-Meta: U2FsdGVkX1/d+S3GkHpQAZ3/5yFCsfXdZxyOL7jeu9Id6hfnyp7C7S8uuk2i5n8/hoNe3/zFm3tjS7Qjrh/HfzmeFrYmWLwW3h215FMc7xvsGCJpy0EEfhOpK14iZLopq4aWj3ExeSJ4ir8H4Fb/1WdGQoPZphhQj+vKHeCAPP/TtZ+abdphxKGzAyjI9FUKAMuFd8TqSByIRo2oCiVXKd41IBqtRrVOQsPV5e4lvr9jLTWpASY79rnMM8o9qxwWGYDt2vSXMiwHucyddtr8fT8sTbJ+NV0wQgkCim+lDGqfNTmlFul5HzBxFdGGXOCIPzNBGbIrS/d6V+wIC3vqwy3XSwVvXlW9LOekBUyFXPMLfeOEi+rN/K1MCPb1KahcwEcbb148DaTbN5pp8zRYYXOS6sPBiDXYiHX5MtAcPwf6MUnhbLMISP+vfLU19lzF/jBFAPcQI9etw+9zZQ1h831azROkMHw1Lt1ipbM1TMwR0uuJ8k7x6uPT/h12dDTBm8TBSLKBCU533c/cDryPceO2Mx65Wk3I8GUp96F09yu3IS8dceNnaKM00zjrVegfmwJXETtCRedJ5Vzp5uselvwih2jv+/iEcaIn48TxLLStUZ77DEdFRWZpTaN65a5KltFbeG/LQCdI7abfnNcnfBe2tNo6lqxjK65FgPbiYkCI0MWFAjmzItoqWAmh/FZlyUy/Rql7WlEYTEgFNotX0vbhbqmtfSvXelPzWHx7IuV6S35YJEeb/owfCTY8nJlwbBLoNrL9HR1hwN32bEbhmHQtxLxD5CuVLsrPvFScAsw12z1CeMFu50zuBLiwMfC1M17djPdeV8j5EpAJA0/gFbDXxu2SMQBYlzbPr1FTHR6tlNIGs+2lE9YDOAIqgBNDr3zrivG4qAwbbHGhttfgbIqhHwrH/yMwoygoEBhiBgQSQkbjl8VaZ61JpJLUhAgygElL2cxX1Npg6+38Q5j
 zXzaYJco
 GYE0kWxmFN8Od83rj86H/Z0EzwGX2ZaeufgArox7k8MRAfiTke6JQCIAzSV5JCznm4LGewY1vCMAgLeJ6XuBovm4pAqHgVg39FXmh1GoWxfGsiXYsNtgjPEcECRq8ifCfXcIH5+MOAOmbL45TubKeSRewQwY3rteXBXPArihpHeLNecX0g1/KChhDnNTpxwvbEHNALIQku1mA5DLh/BtXeflcuwlhP6GSmZwZlSLudnSWI+YHeez20hzXw3nv7B0WCfhw5pwrUJqHYxWKH6AujIsQ03bRAZTuXF14GlQwFSc4d4Y9ZhoS79AwcmR34y5C4S0X2qbTc1cZL2aUu5OlqrUrRD8E1OcswRJnepAQiDoYPapP9fT1DVMdh2QOhU4BJPjm7aIAlZs5dcR2OBkaQiJJrMusNXSGqNaIrGi7ttPwXyxNyXqzXVUasI+ReM38Lpw3kIY9DuRCdEB/8Pt+j7Jk7A0bVnC4a7aqL3ekUSCaMyS5RJrJpXjvvI9JRi3Hspcg+qXZMcvkIgD3UP4RbfCvWePdfRPYFZvIUKUdXNjZjIwu60CRFCo2DWmdwoOybHCwDkH6qmzkkt0qFfirvVHV7XK8fDSNUZghazsPTT0/18b3v3UZMaOhcVq57knvxnRWL1QB85OqjiCzDWSUEhZr7GvZSL96vXFGEL7HHgfYPBYxi2tyoE2vvb3KBPdj3FxHWhylYWXN+YMI7AHual/V6WrIeeabPTwQeUD9CMU6B4W1/Hpt8PG4ohtFiJmOlWYO9PnXgKIAaLveS2kb36f7cg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: accounting_phase() miscomputes added pages on
  drain failure
--

commit 4bbaaa17b8993909c46b98aa0115240eebb00dd2
Author: James Houghton <jthoughton@google.com>

selftests/mm: Add HVO pmd-split fault injection tests

This commit adds a pmd-inject stress phase using fail_hugetlb_vmemmap_pmd
to hugetlb_vmemmap_stress.sh, running it before accounting_phase() so
vmemmap PMD splits are exercised before later phases split them.

> diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools=
/testing/selftests/mm/hugetlb_vmemmap_stress.sh
> index 8d373b5bea290..0c4c965e0e463 100755
> --- a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
> +++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh

[ ... ]

> @@ -394,6 +397,7 @@ accounting_phase() {
> =20
>  echo "$marker" > /dev/kmsg
> =20
> +stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
>  accounting_phase
>  stress_phase stress ""
>  stress_phase pte-inject fail_hugetlb_vmemmap_pte

[Severity: Low]
Can accounting_phase() miscompute added and report a spurious memmap
accounting failure if pmd-inject fails to drain the hugepage pool?

The script runs without set -e, so if drain() fails in stress_phase() and
returns early with nr_hugepages above orig_nr, execution continues into
accounting_phase().  There, base is sampled via memmap_total() with those
leftover hugepages already counted, while added uses got - orig_nr.

Subtracting added * freed_per_folio from base then double-counts the
undrained hugepages and triggers a false accounting mismatch.  Sampling
the current pool size before set_nr() (or skipping accounting_phase() if
drain failed) would avoid this cascading failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D18

