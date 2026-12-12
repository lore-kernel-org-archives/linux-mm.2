Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28A61606A32C
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaDuL3TQ
Received: by kanga.kvack.org (Postfix)
	id 9FB196B05B5; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D3126B05B6; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E90C6B05B7; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 624C86B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:21:41 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4BAC580C5A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:40 +0000 (UTC)
X-FDA: 85534485960.21.02140CA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9228B4000F
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:38 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eaDuL3TQ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060098;
	b=myBpIrmK9iC0pD0V0fBRy6EyK6IfH9fZ50zViIAyqlixEdtK0P6x3PA1sCqes4mxZPtc09
	Lh309/MmebhOjcYrfypMCFB3gTW79JW8WuKDZBEopPMOwjcz6v0f++8A5qK2GTZxz+p6uS
	smfpZOS8TVFXN8xYr3Yzaj33FHrp+w8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060098;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LqmPNaRJ2v9L/5rz9rEF9WfkFB0T8YYKf9uMxtgEoM4=;
	b=18pX9ixLHeFG+DS2+xnQQRTbE8/eVzqiA5eTJr5y8Y7TgGWGIhcspf5nIK1PSX9CRopIYI
	5jr9nWNi9Qig4tKqY2r4VknVJFif8Py67HE4rMYs0JaK46gv3WwAIyQyud/kfKNWeHEIL7
	dRMMdvgd/jpjr5/a/0McH2TDcQMUp74=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eaDuL3TQ;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C1F260120;
	Sat, 12 Dec 2026 07:21:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4DA1F00936;
	Sat, 12 Dec 2026 07:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060097;
	bh=LqmPNaRJ2v9L/5rz9rEF9WfkFB0T8YYKf9uMxtgEoM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eaDuL3TQD04fOb6AejDDqw6YatlNSXE8CfS0Cj5XsGnl3XW7CwCHZr145cHtS38D8
	 5x/EUmEG6cdqOsA2FlgHlSMHhg7rTPrtm8sPbEuBCJxPQObxreuuPhkf0yPOXkVxxI
	 UYFebTCJlZgZLgiv7ned64fnbwpKqThK/yBwQTXkjVXCh2UHcoPEZoS1Ab0d94KOzY
	 35T2Xmat1RtyvDkFOetbvrnqA0N4dv1hr7HSHUH7PRk/XUcqvUm0yPXyz3Q2jEW3B7
	 e/oQ//YbLkLDMCWgQhta+ooAvPtKTc31FXK64G2gkRaYpvIjVSoUpsYNiBd9Lxc5W4
	 iCpI8tsqxKwaw==
Message-ID: <sashiko-outbox-265160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] mm/swap, arm64/mte: add
 arch_swap_invalidate_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfeng Chen" <chenhongfeng0212@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Barry
 Song" <baohua@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Jens
 Axboe" <axboe@kernel.dk>, "Johannes Weiner" <hannes@cmpxchg.org>, "Minchan
 Kim" <minchan@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Yosry Ahmed" <yosry@kernel.org>, "Wenchao
 Hao" <haowenchao@xiaomi.com>, "Wenchao Hao" <haowenchao22@gmail.com>
Cc: "Hongfeng Chen" <hongfengchen@xiaomi.com>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Youngjun Park" <youngjun.park@lge.com>, linux-mm@kvack.org, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
In-Reply-To: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:21:36 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9228B4000F
X-Rspam-User:
X-Stat-Signature: odohkacyq55c1xpfndhgu7z3zkp3frh9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797060098-686267
X-HE-Meta: U2FsdGVkX18O0WL841GbDjsH96Zv2whtepngKP7yZR6zzmyIRLxHaTGl9UPq8uOT5KzGzyiRizT3JdChSA9T/cqKl91O5QbiWQiBzdTDEq9v8Og4WM8+V85IeLq+TmUReH1Tw70TpPqHobSdJVPAP9ZTLa8B1upMT4rHKidYMEWda9qDiJjyxbt7uUfljH/0kwEQYFu7BBiCtZ5y6ev9U413ICn+wb7x+Mk8UXpenQSL3LDLm9etSbzh3nJkTE4AIcvTRMcjocoDYEWoSt9RCnBNEdB18kQ9fSUqo6I0J2OTw6zPBaZOFHDvtU4EX+rukzNgqsvQCFaFS9psZE1c1maVxMm6csFmrUrDwLF/iqzCCeNOZK8hW6h6GTRlr+K/bASEsTHlPONZwTrbAfoKW52XWQScJmZb2+dxuI11fioyTyrQ4uYhwPBb7fA4uv/nDICPZyEJvgeRBZYMW+OBJfG21qsmxBtGvseZwH55PEsckmtZBBQ+5u+5ad0qFMu3e4Pw5kmW0f9X+P8oSX8sdDhHY9ZvuKx/epsZlnxUIVJFu5gvw7AvuvrHR7c7RnIhXOAgr+FhNeuijJYE/jqtlkCBKwhWYMmVZYH7hnesWBJqVawqxIrj9qP6egqg6DNrY9cohB2y0Qj93+bGverpf0di9TyjmN1byvghnLBzFsXH90oizWFogzhutOnQw6/0NlO1m3Zqw3QptwE7kvYRlSe76rc7To9zyY8YkCIZnfrtgOTWyta8T4YsMomQAx6yjI0c+p5KfE/DujO1nUJt5BO0RzGW8tp86F7PubGK21G8QYEblQkXk4OEib/9N86qy5dHyrZiM2HJ6t2acL9fvRWyz/qGHGImI2FwbkgA/sw5AINnnQm4neXkBBu040nTramkGeCmLpeWPow6dV01h7QU6k8d3GQ7EgtB4mh7c2tiV//AZlQPv7Q+j8NjlPz4czFIdmjDPxm3zjTPnkk
 43QNFDnD
 1IUpVZ+rAuapoPUOetII6jpGOK0LWWsGWTYEg2MZNmUYPKRwxRqZqPGb+tjVzquPk7HloYyJkkQXCCFMyQAl0szwI3Vl3zKeRmsYoFdY/xoEoSXBFN2VAH9R79tT0bl/cbdST1Hb8LXw+Lpyts9+ZSAXMlUjgAr3pkpwlF0+8hHDHsy3oS6nX+uhblznsWVHyF17gDGxrQaCLQbDPPrazoTpFmyC77CtaHuRoqnSkDQdvpJr5oeuQinSpPceKkUqOqIxcWh23MXSQ2z4ddaM9bG8mCHpQmpFPqdqka0F1jJusaWVzuVB8+xczejgYgYDFI+w4uExCATOd6p34QbtCTfGYOjzuZDkYqauluhpZM0ZXlPhqUENeJ64U77RgrcfEmtGecJM4E3vTA1o9GgqLKA0h6B2ny9rFmE11M0Mge/ReVB6COPpy9VSNd1AAh7x14xhzezE5aQBFi3feE0t7wOqyqJbY3t7YP35FMZ5iw/bBpKxAWwoTeistwzewGozCQ7CAOdcn3oApG1Hmd5y7Jaz9kpumOeT/by7silvoaOAN6q2fJNnU5pcf7ysbUskH3HUoDLPViV6hYJSGirJ1g1U/cgPghU8UGdnD9ghVxc1kUt7sKV7T6PCKNQtdv8La34A5HMJPgkom+HimMC3xRfV8j+up4xFQ3uKWeCjWznd0O1lFGw53su5TFsGX6V2zbuioCRM13b0x4OKcgtRGJ2MW5xMQeLFBIPU33tmbwZFyuycPKeJ1L3ajNLXz53nQrBSxWKFS7VFqb/Pkm139WnErP2NInRE+IZOliAae0kIdE0b0NKr8dNzu6Z5vf6atBhyVFg3NZ+PGDqE3+ONjqVK8fA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64/mte: mte_invalidate_tags_range() calls kfree() under
  global xa_lock
--

commit 03432cb0801fe3ab072db67b83b7a2234f96601c
Author: Hongfeng Chen <hongfengchen@xiaomi.com>

mm/swap, arm64/mte: add arch_swap_invalidate_range()

This commit replaces per-slot arch_swap_invalidate_page() calls in
swap_range_free() with arch_swap_invalidate_range() so arm64 can erase MTE
swap tags across a range in a single XArray walk.

> diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
> index f64202b69309a..3a7294d17cd21 100644
> --- a/arch/arm64/mm/mteswap.c
> +++ b/arch/arm64/mm/mteswap.c
> @@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
>  	mte_free_tag_storage(tags);
>  }
> =20
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr)
> +{
> +	swp_entry_t entry =3D swp_entry(type, offset);
> +	void *tags;
> +
> +	XA_STATE(xa_state, &mte_pages, entry.val);
> +
> +	xa_lock(&mte_pages);
> +	xas_for_each(&xa_state, tags, entry.val + nr - 1) {
> +		xas_store(&xa_state, NULL);
> +		mte_free_tag_storage(tags);
> +	}
> +	xa_unlock(&mte_pages);
> +}

[Severity: Medium]
Can calling mte_free_tag_storage() inside xa_lock(&mte_pages) cause a lock
contention and IRQ-off latency regression compared to the previous per-slot
path?

Previously, mte_invalidate_tags() called kfree() outside the global
mte_pages.xa_lock.  Now swap_put_entries_cluster() can pass up to
SWAPFILE_CLUSTER slots (512 on 4K THP swap, up to 8192 on 64K), holding
that spinlock across all kfree() slowpaths and init_on_free zeroing.

Because __remove_mapping() enters __swap_cache_del_folio() ->
swap_range_free() with local IRQs disabled via
swap_cluster_get_and_lock_irq(), a reclaiming CPU can spin on
mte_pages.xa_lock with IRQs off for the entire batched kfree() loop.

Collecting erased tag pointers into a small on-stack batch with xas_pause()
and freeing them outside xa_lock(&mte_pages) would avoid holding the global
spinlock across kfree().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.1868=
714-1-chenhongfeng0212@gmail.com?part=3D4

