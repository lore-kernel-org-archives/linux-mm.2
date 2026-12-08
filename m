Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40811606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTs4gTNq
Received: by kanga.kvack.org (Postfix)
	id 050FA6B05B3; Tue,  8 Dec 2026 17:47:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 027806B05B4; Tue,  8 Dec 2026 17:47:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA7E36B05B8; Tue,  8 Dec 2026 17:47:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C31466B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:47:05 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1DA4D14026E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:47:05 +0000 (UTC)
X-FDA: 85522302810.02.932D427
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 87C86A0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:47:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iTs4gTNq;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796770023;
	b=TC6V+XwT6MRh4ly9pa1iXtO1s0ZlgmHmaIGoFuKEQYaVcmJQEhGuo32+8OLxlkzikDrDLp
	Z90x15Evr8pQOL3QTQ3YVW4rGepI5JFBbGsDFxo8rNkRUlDStIamR+M5yAbV3rIDxHG8uv
	oK9gggzd4pEnBhHlK36HhECKzGPTuwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796770023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QGFTLI3OKSPSU4OE2fnxMY8u6t3XI/N0D1YY/p8zas4=;
	b=QVtWsVOk7PDN9bk6vo2tgFJjt5SvMYTNvvIyCUXtnLvkTGAQPxMEH87HPlQzGMnfwfPf/r
	SFWlplFJydNiGNtRgMoCubNRDz4Uu/STru2bV5Dj2alxsPWbPIAmP3DD0Mmhwk9+TfvxYx
	CzYuI9HT9cq+GnJCcFzbg+NjpMFFV2k=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iTs4gTNq;
	spf=pass (imf15.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 019E2601F9;
	Tue,  8 Dec 2026 22:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0141F0092B;
	Tue,  8 Dec 2026 22:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770022;
	bh=QGFTLI3OKSPSU4OE2fnxMY8u6t3XI/N0D1YY/p8zas4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iTs4gTNqIf7z5W+BmuAzp4BXNlrvKJiqQQhB/wZwXhfaR8uAT6oMKVkOa6W6nc6Ll
	 YO62DoxKaYNEiUJX+y4SZKvIGxXFHBSoR9xGl6oiKn6w6qZ2ZQ4hc6KZ3786JdJZQA
	 wTUCTacg9y0v7quaEjo6ZHSUPZsyCj+RB3EMceqQ0FkF74RcKQOP1t911lwiMOagfy
	 Bb4ll1wwgYhY8LpOLMXpUBtPAP5Otj2ksSwcY2DiJ5KNbXYfwfc/t0QLjoIiXWu0my
	 GichVoDmRcJ/rjq7djWxF1GV4n4qarQupepDxkwVQgGlVfWEDYzIWUPeCTP1VbS1rI
	 RDtjxOao9ICXg==
Date: Tue, 8 Dec 2026 22:47:00 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axiIkDkzZaxRyK8-@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 87C86A0012
X-Rspam-User:
X-Stat-Signature: oxosg4niqjhf9whqxkczcgj9qkrsureh
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796770023-697178
X-HE-Meta: U2FsdGVkX1/VOTYUXzM3/2HOV3CEkaJwwfk10ZGYsg5tbHE9UP/4JjintWwtrJlnz3G0NMaCGZhyl2y9mvN1oPCinoPPWgf8C/sP1fSAPtRiLgvQPPDx0ptipx5Vb3861u19XcXA7mcrAAn1AvEUZ0ODaa7M/uEel6JJmiFmrIKuryQJ4w6Qt8jEIys5/iwq0KQy9e1Ntm2oMPTATbRa+Y2rzdNXSrmzYWLKXAG92JtF2eVWGeDoHSGwLWbCDAj6YrVfndsExuVWyE8dXkGQBmBYk+y7ZtdVK+wu0c/WNW/PRjCzxHWmxL9/l8kmqzwR13/iA4yIxXKJTyvlg0pmDjkTpLQOHDbwNRAIn2x8/WRI9Lu7RtPBXfyzTSSQyIYWcx5BW3MbjDjpxdIc8VRUE0oTWO2KiXELH0iLLPBp5pvsFFiprtsYT+rqlXTuqdXfCVyTNK/RK9rAL27fE7mDWmqYNQjqrkQIJPW07HNDfL1qM6ygXibUPz3mYYb5ydYUa2dD8KO640VdLgDXmlAlISqsZbIBY6WovOtsti2NpYgty5QphK12nPChJXQgWhedmvYUyQ9q9hFd4QxMpkOkFwSttAye84L+c8G7rE3wo+yhOVbs8LGNko61Js+t/i3kWEum46ccE9EUxdoq4ALoNpMDzaJDmU7j4A4Phoz/qI/rVpqT885p8MUa9fHCOkt39/eky9X3Y72Xo96ChUr98HYdRJpm9L1a2nQOtL26ioT7+tjIp4PdUyM3vbjieaZgfiOyE7jfeQNhqXP+LV8I2ISoSKzpiRW7ODBnKyXcM2AsMpzla7sy1mAEArl1nYbUY4+WoPmxTTuTiYu591w+lVBp9lGywgKhktDGXAQD6pf7ap5CboElSI2xtFILn247oT0G5W+o6WDbwocnbxewcp826pwpJftqv3sZdiyCxcfrh2wFeUPEo9R5bPDE8ZiEHNrjT8biB5ni2+RIEyc
 NPHEm2SU
 6qI33dbc/uHWR4gcbyMPgIYxQeVF1OAZaj1PU6pDhD0Uaj0m2mTJReu5ObyL7BLGHsj+psU8apFxrIj1ad+etMARE36h89DBU9NbCWCwZ4vVhftOaS3LGwFcAhyE8sS7oUdx34dO4lAv1KKT49GVIMABc3c4b82oJuhym/9XCICS7LlGwT5yYE23NnnaUnALmlVj/qcyoUB4Fj9oWv5RP2qg3eEGI4yF3z1pgBCHIKO4gNkEenOg7ukwedoDQOS+0529k0ELbdIVDQ6q/wfGgWDKBFjQxgjWGzGHfSDRLUlciEFtXhCJxGCTTihhRL2pbUtjsQktCW0vV79b11pJwS1R+6o6N9ClY/Sz5UoOuoQfM50DsZvPtdzOelJfKj+7rACJiExlYBeHwk/kYqFLNCcbBJkD/WwUKyqbQELWZOnYfZ66C9Ke4JUEvPDCvLqNBYPpcSht3frEognujtpZemBbrrgHYblrYRs/5Pxo62vvp02+VomLdSgmnSA6kT5FJRKo9WMX+r19qJ28FyuFhfLUh0xuass/6FWDVGsU7ewWFvb9wI5qFtPqqti5Bbpnnqgo6iZtdzPFwbsh3lr4XB1fCBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> Pixel 6 fragmentation numbers [2].
> 
> Removing the shrinker avoids mid-swap compaction stalls, but without
> any automatic compaction we risk regressing memory footprint on systems
> that do not run a userspace compaction daemon, and on systems that do
> proactive swap-out without hitting memory pressure (no shrinker
> triggers).
> 
> Replace shrinker callbacks (now removed) with deferred threshold-based
> compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> configure or disable it).

It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
tunable there instead of doing it in zram/zswap.

Should this be the first one? :)

