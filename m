Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE1C9606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3ptW5sT
Received: by kanga.kvack.org (Postfix)
	id C338A6B05B5; Mon,  7 Dec 2026 04:25:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE3E26B05B7; Mon,  7 Dec 2026 04:25:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD2FE6B05BA; Mon,  7 Dec 2026 04:25:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 846966B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:25:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D0968A862A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:25:39 +0000 (UTC)
X-FDA: 85516654398.07.42FBAAC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 376D84000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:25:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X3ptW5sT;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635538;
	b=8U+li8YW9m0pFw5pjDFa+Ye9LqIls7ZJhBlI0h51wwqv4LFFKDWIb+ZQyNSiSFseXSuEnY
	lZaVNwQ+5KRzK5rZ1IQh6WgzwwLr6kw0I52jI+/1Cx0RboqophqfAonWk0dx032N9Mg4HB
	Xe0E1mGMHMedGtM044M9nAm6+NEFITg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uj67xpROdNKDwtLLVYpZRgDLMN6HmI9ioAIns5Bm4sA=;
	b=PjngZ3XfDFoJ2EycQys9pY/RPGSCUFKfWjQ/PqYkeN5eeKVUvO59gzNjOoeFgLj91fD4fY
	xox7sAZiJycKgGdVVZcHEV9s3zujPZzkj946ovQCc8cm9j7kEmI1irlYnUkETs80oMzQlz
	u15dyrBTImLMH0RVzmgTbvDhIiPOAYw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X3ptW5sT;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0A9C61EE7;
	Mon,  7 Dec 2026 09:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C468F1F00936;
	Mon,  7 Dec 2026 09:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635537;
	bh=Uj67xpROdNKDwtLLVYpZRgDLMN6HmI9ioAIns5Bm4sA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=X3ptW5sT92rH2jHKfWmnVPsJ2zMjJtdl6SLdgQnKRQrriYRc9oSlaFuxqlLe5ifYK
	 H4bEOuJ6L+nITtS+YJNXBOlSJDsTHJrVhYKewCQYFpokn5ymPxDE4w2+tf5cU21DaL
	 xg13SZkQzFs7uMXvjZ4h626MP1eHF+Bs0U6GKpss2VRa9JokxB7e87tfeiNi0n+Fmi
	 lUQ9ZXg3C4bXogtxBcjRjRF7aAUToXW94Kox4SAH6yWLef74d3AYfcnz8PfxFHW6g/
	 j3sjOLXuegCROzwzb8sj8Ugp3uTe5TUczQoN57AXrtGs3T/bMcjzAcHvqNV4kIJT6h
	 rucyhSD2PdqeQ==
From: David Hildenbrand <david@kernel.org>
To: linux-mm@kvack.org, "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
In-Reply-To: <20261207080140.29643-1-alexander.sverdlin@siemens.com>
References: <20261207080140.29643-1-alexander.sverdlin@siemens.com>
Subject: Re: [PATCH v3] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER
 range_init stubs to inline
Message-Id: <179663553544.4055.1182705790380124806.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:25:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 376D84000A
X-Stat-Signature: eps8qrn6kgiah3nawbm3td13nkcy9cjy
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796635538-717478
X-HE-Meta: U2FsdGVkX1+wHkOT4ASpdw975nSvjDWJ7NCeoq7vacvruibAJ+XjcQ2sRMHMj2JOC9m+a+M4aDjyY/GVL4ihWOlDoh/wH2e+KSOnNhvdt9WSqMsSXu7NoiZNf6SQ4wohSZwSMiyokiXu7X1C/4xHK5boYRfuTjsI5qrG6XTY9q0407XSR2YXMVVyZne6WsOOEviggcQ4MBQVVcX9H2JDn0VKpJWwWLQKVYnSJAJJJjtKyKWA0r9OateRK8/88zCXQuxdM2CStGlgs8LjdnY54sX1bF+mJqzeUlVQyfifLL7MTud1YGdhvpF/hquhJYNoKcreYYofYxlhlGJsmsL/p0A756a8ffT4bg6mJzWwPnWS1J/hFGq9YclCnzyv/kGpLwHFkWyZH8QsIScHfi3X9kOOYSZ1w+c2dR9KN/XAvnAXjJmTwP6ZszfFsOa69khnpc4wjjYjAyB8rnVWUmuZHF5VP5xW4j6qgozE/z49GvII4qt+wm4Jq0ECxONM4Jq7AxQA4DMPL8s6eKlrv57ZEMXl/pWAsqg2tdZjPtmja6Hg2cGHfUr6gBe65cFslg7wNmgTjSa+dxg4uH6CE5sE56hDOUbsi9Hdykv4CW/CDS/k+Bgcku+CIWffOZZWxv0KDeVlV/5S/iw2wQewRF4ABlG+TBKS5yaMD9I/smeOBVxR+E3uX0OB6wvjixsTT4GpHeTorwVAXJe0oAu3LML9SHatmS7bTgEVdCuHRq3sUOb6XaOTJMP4hxzFeSKzhwN03XHdPUBWz9HvD33KvzYaE6/Lme1iI9JppbZlbrbduNJGh1Kv0BWlahVRR6WcNFq7lU38pCQYyypnrPFZOhEIFBuNFIq90xrzIImtPErBpPP2vRM2bXH9kir+l3TdS6qtswjG7m2B5XGVGJhgivJ3d7ZppKw3f6M9EL04dKEA4yZeoj6O0Je/cKEjR8YboofjUy+/xnOi2m1pry1Bn1q
 3XgmKEmE
 M0Z/Sp6gVCYVDumUEVA/Ome6sba3i8Y/W1ngmCbOUpWAA23Glwf+g9fCVpDx7cbDp53j8X5JqKhdHUJ6Pu+hXjnygKW70kDoMgd18BbpS973rRS1zR+7e1cJ8w39uk0lgyHp4pDhRNSlqpfZGu9WXy8EHTEAXCiRZYGmWadNWM5XVb0ui4XHHDDRYBQ9xnQMV8uqaYp3OytNiFV7mG5AP4uKPbfXKOdXCNz72zMmWSdv9l7wR8+2OOhuzibPoKzWQyQWhX3m0JritzZ+EIo1IlvAXBL6QAPNOn59UlgeqBLGgu1IS5ijb2F2EjpeFDAxf1mXWPRGafpEpx8eEj7eRu9hT+4N7onxGnSq1oBWPPBDVYiyrv1Zww9WSFbjcvjp5Zv6SBPCETEH68g7kZWZ/090+x3HPoNYcVTAs8wD1gtHbl84cG1ZOofCDaP6nccpBn9e6+V7tK68mO7IKcXSiJW4nr4/hTp8l6pcMXFXkMmEA4roGvveTb2THLyA0toqmhTWDUz76EUveIezKS3FN7BWy6Oqfycx3H+Y3SxuA8SlLJcc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 09:01:34 +0100, A. Sverdlin wrote:
> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
> mmu_notifier_range_init_owner() are macros which discard all arguments
> except range, start and end. A local variable which is only passed to
> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
> builds.
> 
> This already caused build failures in stable kernels (e.g., 6.1.y [1]),
> so prevent more problems like that by avoiding macros here. Turn them
> into static inline functions with the same prototypes as in the
> CONFIG_MMU_NOTIFIER=y case, so that all arguments are consumed and
> type-checked. No change in generated code.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
      https://git.kernel.org/mm/core/c/8635fb77

-- 
Cheers,

David


