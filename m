Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0A38606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUWrNbiC
Received: by kanga.kvack.org (Postfix)
	id BB17E6B05B5; Mon, 30 Nov 2026 05:56:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B62686B05B7; Mon, 30 Nov 2026 05:56:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A77936B05BF; Mon, 30 Nov 2026 05:56:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 818716B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:56:36 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0CAE01609C4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:56:36 +0000 (UTC)
X-FDA: 85491481992.20.FA9C499
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 60944140006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:56:34 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUWrNbiC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036194;
	b=T+qiUBiy8WcCQDn3zE11l8wBZDDtqZqLYh8HnLfW2QXZYyDclp0C5RaPh5siUmzzY3SzW7
	nh8bh6QsZWavNDuSarS6UxHd0FNBSnQD7nHaRxqUavUB00HrwuRlFANht3CueGwXGulP6k
	X7ER1unIXhpkMNMbb25DiPJX8Us45Dg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mSMWpxcfuA1K8OzwYasdPDH7ZOGuONs3LG3Y+iQKNA4=;
	b=kz4twKgO34UEcPCEPrjV/ycEuKgs3y0cDFqnmL8TWJNywYf6ch80iEntye4Ufs0jWRCwoE
	JIT/yoVtJki8F4FMoNv1SMk8Ku84Aj9qPXEmPdb13bxhvWsKsGRymUvJZzPAjVN0n6xp1j
	Nosogx2WGJ0MD+8Yhal7h1H3c+6nW7I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUWrNbiC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3AE8961F0C;
	Mon, 30 Nov 2026 10:56:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79ED01F008A0;
	Mon, 30 Nov 2026 10:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036192;
	bh=mSMWpxcfuA1K8OzwYasdPDH7ZOGuONs3LG3Y+iQKNA4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QUWrNbiCZMWKJmtbGYThe31/69d4iJmBgzQuWi+BZEYtHZpU2W1YKWwzaTUkHj1n6
	 zsBj0oXSBdo5ONiTOOmyDL0o5ebOu1VQVrQKPQdvliwP84VV9lYIMXOitxIoYHf6J8
	 KVUffmk6jVuVvl3HU+i/xjIQNPkJ8Xf5Uwv096C6FfSaY6FHQsy6c8/JE7oqyqhIpf
	 4SdozBKOcwh9QxhKI9NSYov/RvvbpTW7QOLYqBDwLZ9Xuw4LIZQH+JrxX6hO0Skya4
	 tJlZ97p9i1agQLNcMvu4d/SkASZOXj9+SVxVuq+Xfs/iHKh44NGf0hheC3c63As7Zr
	 tEmg89RbeZsrA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
References: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
Subject: Re: [PATCH] mm/memory_hotplug: return early from try_online_node()
 for online nodes
Message-Id: <179603619019.5163.7031883770685052728.b4-ty@b4>
Date: Mon, 30 Nov 2026 11:56:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 60944140006
X-Stat-Signature: 4dxzaxjgf9tfjojuscbxeh7yo6rkw3mb
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796036194-47397
X-HE-Meta: U2FsdGVkX1/NJSTDc02o1XBw8r4h5ZuDkPOdLcAGmXo72t+blDum20+8eQfHTjyTyUnMDFpc85moyYXriuQfDLkqY1bT1LOaozpmF+/zQW8cVRg3VwxtLQbhkH1n7cagwTYIJhezYZU8O3M/8igynUqHF9JfFTfWwWHIBJC3y3OJxE9NlkSQmFgve4AzMfYHCg+KDIUByhtlx4LcDF69cPQ2dQhpIpjwXeu008Zzmx9ewWg3t1Mh0uqMSMpR/bj/7x/LZc3RwADAJW80wPhnbRgEwyKjSx9eYGjvAqg14xalEWy6E8yJnSUi82zSJZ3Epy08+DGffTVPruZuu67GfpiruSMGHTI180nw+ijUJBauXglvtV4y30jEboVCK+RVXLWn6ELub9uGFS5uus9LHXc6IVHJnxxvNOxo1eTpHpmxAjhOlbu57RBB9by2OdX6fSW+q2YNeN8Ahhiwr9pW3vABUVRkW980fPdilC4fYDQAygZj+F7LAWc1SCTlapv9lentzRQnByCa0L9gKek/GvAIUlwWOQ1gzpnPCgIfLY8EMWb9NXtA2k0UPlaQBVRR1/qkGwKn08GQ5krj9WHJ0vDbtdkI6lyyMkfv+X300dM3FDvJWLKMOYS281LjAhab/b3okn8ecPUBe6p8wCkaauVad/kN/MySrIIYmHoDNGdo+VM8PhCrJNjR2l0xxoa5rCV1waXf32aE3OM60A8YIZC68oPUDpgBRkZ09zKhBFLRIUyVb//k5TA5TlxnTsUqTlY1vWlbG9927f3Mt80uKibo0RgYT83VEH9YBNfXG4J/Yhh8vaEa9T/eOVGkHNoB7zqTHjn/ix7NNj28ZD/gO7YcnD9nFclg7KX8YJZwJq7alrG8oe7lEDwjH9TWDJ83EtIMJzS6HH/3QINUUa2ebjZdqlMtGyh48dmxDSJO+gatseHkhjAfjikbrvlvN4Zf/ehhqMBGxENWWpyX+wj
 EKcVICKF
 LBrsyiFjsXz3r/JpB9h13UbjzXs/qllj/t4P7nsLvb1TaKbv1sLNDwRikTSFt5zHYOtTdRbYYxfJ0zjjXw9xT3K7vctRs5aAu1mrUG4T2VM6keRKpoC9jd1w9p8dHaWcOxEHdBReu1rTNJaNIiniMzNPr1Wm/m84O3hOFvi9fSRlAHjBFxIvR7+O2bR87+T7bOafFRwOzXRUndv2gQEGRj2v/4G60dY0MSzpYbaqZibUbfjBKBrAcCmCnKiDAs5Klu/ED1D/pwkpzd1rXTzdPCe83K5Sb8ukw/aYY6l8neAFdTRaeWR/zu9M9E80U8g63mn63ipYAWW+TFcdOGSE9SogVU97UjZBPMN8Mc1s9XDTeOKTpbxi+jOrJYA2x0r9UJnw8dgK9I14F6/KXpum7bc52SZrkzvHBuUx5qXWfQ1wirlVL+yFyKk9Y8h+okBoOxzjgfZ51S/0+1VQFVLT/gi8MYcNZu1mP6b2/Tmep3hNERfSq5cIQA/XQgRm7vSktoc84
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 01:37:51 -0500, Qiliang Yuan wrote:
> cpu_up() calls try_online_node() for the node of every CPU it brings up,
> so that a CPU on a memoryless node that is not online yet gets its node
> onlined first. try_online_node() takes mem_hotplug_lock for write with
> mem_hotplug_begin() before it checks whether the node is online.
> 
> mem_hotplug_lock is a percpu rwsem, and taking it for write waits for an
> RCU grace period unless another writer released it shortly before.
> Bringing a CPU online through sysfs, as done when hot-adding vCPUs to a
> VM, therefore waits for a grace period although the node of the CPU is
> almost always online already.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory_hotplug: return early from try_online_node() for online nodes
      https://git.kernel.org/mm/core/c/1a4211ca

-- 
Cheers,

David


