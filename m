Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18709606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhtmo+QX
Received: by kanga.kvack.org (Postfix)
	id B1D3D6B05B0; Sun, 20 Dec 2026 17:33:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACE206B05B1; Sun, 20 Dec 2026 17:33:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E3AB6B05B2; Sun, 20 Dec 2026 17:33:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 553366B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:33:35 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9A46E1C41CB
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:33:34 +0000 (UTC)
X-FDA: 85565814348.17.38C6FDE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0EA17C0006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhtmo+QX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797806013;
	b=yKip5Al0Y5JcW2GHGcAqZgLIVWiqkLfpbus3RCHKRF6aWE3OqYbMnQariIc6B8MSXRCwRe
	me97QdGYmn8fzkLchOgiaIBwfkHAGpKSd+q8dS9DYhzAglTe0Tv0AThNVCrhFA7ZQOTyv8
	RqRFhLptJm/+Dfqc1FAz7tM4S9MmLEQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797806013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rSaaxYefY9ihsnf5kP4O4QsI3WphrklPv96NXNygMLk=;
	b=u9J60N2q+HTtJ4y8EexSJ5J0Orh/B23TeF57wzANrnm2UkKp0l68wn6sLfjimZf+b/1j8V
	5VEE16oDxA3SmhxI2Z51VYEoCWlY3XjXhxqiUP6iTNnb6Z3Myf7MznGrVJhb3VmuPk1GtC
	xyhq7+PVR4P7YqpUoJIO44qpY5e5XHE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhtmo+QX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 795D860F17;
	Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A1A1F000D9;
	Sun, 20 Dec 2026 22:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806012;
	bh=rSaaxYefY9ihsnf5kP4O4QsI3WphrklPv96NXNygMLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhtmo+QXhmT03VnpBcBNta5M5f/oe1E/kFkCKXN/zJ3+IOiLz7OKeHpphDdJHTXG/
	 eXmfbroZzNnopntFzaV7/MiL/zeFJEqJAON/JZtm6x0EwOBgk8X1E0pJ8F93ANo8T/
	 CboQ911guWeKkq9W3xQ2BddiJNNhpICsX2akGSWcO57WKX2Rtys4tpv4Wd/PxVZtKM
	 OIzuWbsxRu5yDLslpRhVunrkKS+TaIs9NPn3vTM+uqtJtvPRMxodljn3jZObb5IykX
	 pZZ3QPhtmKxT/IBdh5ibQgrNIRICMip8gQFzKVgIwA8HNSmkCYHkGNS3n0wraZc1Yu
	 k1pWt9D7hEdWw==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Sun, 20 Dec 2026 14:33:24 -0800
Message-ID: <20261220223325.111961-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193706.65209-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8zt4z9auzocnnz98grfmcsr3yi83r8fw
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0EA17C0006
X-HE-Tag: 1797806012-563331
X-HE-Meta: U2FsdGVkX19bN2tUWb5duvnKl1wPLAYtR8R+xL/jQM+k45HVve3h4ADlZvtZihGh7Q0xjA+xQDT0zurlElKyuzw7GSl1ywPuQRtUjtFOiKE7mVmwU9EJ//kTTDwA1FP4vGzAjmtpQIMOqei2irhGzMBASOtZDt5Nrr3XHgxCtiScGhHSL1GVMXucifypAeVOGgvbDsaI3bxasY3D6JWhsnj2ikea9XQkGPFVfHVkEIpf3chi+bRY51VgGciHJwr/IRYa3DU7pS5VWsO8nqy/UfVfDurRgGFZW6hQZ8/x7/0BPAmqLr+WtsvklVFH2gh5nPaMoAXqbUAVqSZ7mmW198JeXQDdR3LanlS2VozoMqCzQ4K186SEWO+SvcI0ZrS4RcK+5q+ZGWhZa5ods+1v6WC/ZGnAe6iGUDSl9xzUcNoSPhOJ8RDXMu41VAjuiFu1bXCsQzuRpxzOkqOG1VMPyGkXGDUrBBF8h7ipUHcGm3e0j1zPCnHX9HpmaYXDtoyRBXYxLilpBcwd2vRXloMlsmihzDsgkVpI9cT5pouwb4F7d2jVNs0kN5d9UD4XIxGSI4gNfyDNeSo8uMEC4yGI6gUceWyg/Nr5k0w6DUZz2fDzNNQxlN9uvqfvibHy9xsinjkIIFbcM9zonqdAtnIeXk4YxV5hJr5Q+VAsvoRNg8u1x19X2GqrBf7nHM6R5ezlndRjsTCtH66ZBCC/uPuqqVICCsBR/MeAXyFN++P6MPMLD1JVix+3mrJiipIiPD6XWRXAkcrE++dcsRXWqz3HiyjI0jaX9Z+gKaLZtaiqOm6JN0LZYR63nuJ7N1ZTxtIFyTtA6YLz4ou6YPSVBbG5TMLI+UKy2pIrZEalHm03BqY2ClCRMVAwlsqZSWbOovCWefdcHwIGm5jxodjpHcvjejQVCES1/g4V6w3MXAEdNvreZgmLEoSE+LNUOrG6q0Pp71OYql05uz4QU21rRZq
 tEsVKQSj
 3nqMlUHrq5lS6XJg1tCl4vDL8w1REdNvpiSK0ETU4ZfWxwAjAG+hQrBJ+8aojEDARtL9trS746RVbCxzq15zHH1bF404/Oq2RpOykm3dIGOHAVzVjLnH3ImgODZ3HJTsi+0XVTrqNxEKT47mqvr6IPLsXND+2Wl83uKEmntPNx+gjhQKpdJJzc9ESCm2eG/VGoz9sgNdz0lx5KRfiOsn5zPnjww5UIV+YEe/4x3N2HbTCk5NJIF10bIm5rrzANbONrCFEPLN0vI6CK8YJa+Hq7SaAQJpZdTx9kFJGacRHHnHKcpr6jlqhO6i9gGJiGtIDLdeAPnFA3CoNlPnuJwm+hIcEsd1jJCu3AHbq+hJAMHh4LDlNBvYkr2qUJunAFBR6kg2ezudcvy57uaIG6pp5l1fpd94uItKChVFofBg/o8GkWjBibGkz71Z9WyKYpW2WLjAu0LpDnd3Yg2mBWcKR30o0qttVOjrFxJXMtsl/XriYWKfPkOaO8A6pnfvvS1QqBlIzXVkDDdl2CdBclJnqSa/VbsYIA9eRb0qmCqwdL/WKGVU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 11:37:06 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> node_eligible_mem_bp is the ratio of scheme-eligible memory on a
> node to scheme-eligible memory on all nodes. Its access pattern
> alone cannot distinguish hot and cold regions when probe weights
> are used.

Some readers may find the reason is unclear.  Could you please clarify?

> An age_ms filter can also describe eligibility when age
> is expressed outside the access pattern.

Maybe you are trying to explain why you suggest applying core filters except
target and addr filters.  The intention is unclear.  I'd suggest explain why
the core filter should be applied except target and addr filters, in more
depth.

> 
> Evaluate core filters alongside the scheme's access pattern,
> skipping addr and target.

This looks good.

> Use the first matching filter's
> decision; if none matches, use the opposite of the last
> participating filter's allow value. A region passes when there
> are no participating filters. Only LRU memory is counted in
> both the numerator and the denominator.

The above sounds like too much implementatioin details that not introduced by
this patch.  It is just the existing behavior of core filters, right?  I'd
suggest to drop.

> 
> Skipping addr and target keeps the denominator independent of
> location.

Please put this earlier.

> Operations-layer filters are excluded from
> eligibility.

Please explain why.

> At the action stage they apply only when no core
> filter has explicitly allowed the region.

I'm not sure what is the intent of this sentence.

> 
> Route the shared basis-point ratio and quota-score
> calculations through overflow-safe helpers in the same
> patch.

Please don't.  Please keep a patch to make only a single change.

> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v1:
> - Apply all core filters except addr and target.
> - This follows SJ Park's suggestion.
> - probe_hits_wsum and age_ms now both participate.
> - Update documentation and KUnit tests.

From the next time, please post a new version as a new thread, instead of a
reply to the previous version thread.

>  Documentation/mm/damon/design.rst |  16 +-
>  include/linux/damon.h             |  18 ++-
>  mm/damon/core.c                   |  88 +++++++++--
>  mm/damon/tests/.kunitconfig       |   3 +
>  mm/damon/tests/core-kunit.h       | 240 ++++++++++++++++++++++++++++++
>  5 files changed, 345 insertions(+), 20 deletions(-)

Please split out kunit part change to another patch.

> 
> diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
> index ba46e3a4dda7..09b1f149b8e1 100644
> --- a/Documentation/mm/damon/design.rst
> +++ b/Documentation/mm/damon/design.rst
> @@ -862,8 +862,20 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
>    (1/10,000).
>  - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
>    bp (1/10,000).
> -- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
> -  of a node in bp (1/10,000).
> +- ``node_eligible_mem_bp``: Ratio of scheme-eligible memory on the specified
> +  node to scheme-eligible memory on all nodes, in bp (1/10,000).
> +  Only LRU memory is counted, in both the numerator and the
> +  denominator. Hugetlb and other non-LRU memory is excluded
> +  from both. Eligibility follows the access pattern and core
> +  filters other than ``addr`` and ``target``. Operations-layer
> +  filters are excluded.
> +  The first matching participating filter decides. If none matches,
> +  the default is the opposite of the last participating filter's
> +  ``allow`` value; ``addr``, ``target`` and operations-layer filters
> +  do not set the default. A region passes if no filter participates.
> +  This differs from the action stage, where core and
> +  operations-layer filters can set the default, and keeps the
> +  ratio independent of location.

I feel like these are too much detail.  How about simply s/ target access
patern-eligible/-eligible/ on the original sentence?

>  - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
>    (1/10,000).
>  
> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index 5303a4543edf..cb87cc85dc83 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h
> @@ -184,9 +184,21 @@ enum damos_action {
>   * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
>   * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
>   * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
> - * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
> - *					ratio of a node in basis points
> - *					(0-10000).
> + * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern and
> + *					core-filter-eligible memory
> + *					ratio of a node in basis
> + *					points (0-10000), excluding
> + *					addr, target and ops filters.
> + *					If no participating filter
> + *					matches, the opposite of the
> + *					last participating filter's
> + *					allow value is the default;
> + *					excluded filters do not set it.
> + *					Only LRU memory is counted
> + *					in both the numerator and
> + *					the denominator; hugetlb and
> + *					other non-LRU memory is
> + *					excluded from both.

Again, too much details?

I think below parts are better to be reviewed after my above high level
comments are addressed.  So I'm stopping reviewing from here.


Thanks,
SJ

[...]

