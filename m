Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26EC5606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KYx2iCVC
Received: by kanga.kvack.org (Postfix)
	id F3FE66B00EF; Tue,  8 Dec 2026 17:44:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F179D6B05B7; Tue,  8 Dec 2026 17:44:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2D976B05B8; Tue,  8 Dec 2026 17:44:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BA5F76B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:44:54 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4ABE6160212
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:44:54 +0000 (UTC)
X-FDA: 85522297308.10.D58BDA0
Received: from mta1.migadu.com (out-223.mta1.migadu.com [95.215.58.223])
	by imf21.hostedemail.com (Postfix) with ESMTP id 19F431C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:44:51 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KYx2iCVC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.223 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769892;
	b=ugKX+WqjkndjI0+4jpZ+XR7WmWrHOpQoSl2D3eGM3XODYzpV1aE2F8CpF3OMRhxPCK2jGb
	jNHlT+70QzfRwLB5ejGw3RkyoSIcaN/hhq9aIrZ3fBB5j00m7lksuQI/MNIpbWmDB2PLfy
	wLczfxPYAptCb+TU5UhDrHmg9BPLIqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v7sxDmEhWay53TED344YAEcl2zKk83xuDB3HXd+Hdc8=;
	b=rKnBx/orEGi95PPV0KHISlL5ZyxTT7iozHnp4DX57wjVA+q0D4IVUTXttU6EjU5L/ZWxGC
	yuh8M2+ua9IZlNj0vipbNlXESwJzNJtQTIjM+giZcVri5hXmSfHUKI529bQWClhHMs/5wK
	H2VQ6viCfzPwxuVWrWZgVGj61C6Uri4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=KYx2iCVC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.223 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NvbiJl8D22SISJy6xk1b0jiAxnAu5/mV2Pxql197AoQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769890; v=1; x=1797374690;
 b=KYx2iCVCeHDtYkLUeUDuSOw6uiRp+FuaCJBvZmba9BMRU1ZdLSJwF6e9mU3jDN3WebbSEhZi
 syPe8Ds0xp0lVIaBDy95wYhkkR455pYcDuxzD/1GM4jh/6gnysPUDi6LW6xXV6fGhsbIgxAZMWg
 iP0RQrmaGxKC15sofo/F+0Mo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cd2f39acb5cab805;
	Tue, 08 Dec 2026 22:44:50 +0000
X-Mizu-Trace-ID: cd2f39acb5cab805
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:44:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
Message-ID: <axiIPMhmeQQjKixW@linux.dev>
References: <20261208222554.1468689-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
X-Rspamd-Queue-Id: 19F431C0004
X-Stat-Signature: on9aorcj84g4mxrxf49ss4h9jzopebx1
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796769891-397910
X-HE-Meta: U2FsdGVkX19ar+e0+zHJwWMi3Q3oAXmtCZRZ9bztoByuAgBe8RxMs6QJuGRXmXQ7ScFBe89zB7jHbtx/R8gbVyTxyV9xV5/EgMy4wNlkiMvrZpv0MviDpv7TSEWMdt6+qvoPPRZaLRgl6NqPrtaY6cIzWRKP6ZKxUVSqGUAaeRYxXHqRvy8XzUUpNgq7c6dmyQG0Fo12PhEPhIJ8DwbN7Ej8S+zMNsbT+d7G0hf3FLZt6RTkmlVQU63Y9PKpW8eoycJjGSz34HWYp9FghkQR0CURBh8c2eY8aFP3VE8sNkYcqlrCSsCv+LE9i1oUC2Q30SRuUUTcKoKRgSkfS+bi25oQJyRmEwSrt+7sI2A0wvGcLgvNGPNbct/s0JLz575KIAFcQBFxbm9qFJ2W0ddV7aCF/LjOQiJYaSziVNEVCRSNQmnwLc6DHUuIfZMVU3g9IDz0DRA5ujw3ux3cvYT60L5GFOkLf8FHZIFBg6lJnuM3V8IyUdfjgNARe+fIgrTgqW65z0CJ79BLwxGQQ6nnXphWu1a+XsW4UUZEbg/wlHGlX2nsTElhEG5U2YVrp3bJxDytou4vtSnyXpWlYOANR1zrbyDdegzUsXVdSZw1KX3FRYwRzEfQTboZkshRp2fIxojJnxPa90VEhVdx4Ivg0j0gK5/LRq/HLk42gkCjnCif0dhdf2n+VI/biEQ+zwpamTIiNWNTBOmx4Z+Y9aLpCRtpgZYx3+xQ5GtLSgZh+uuAHpAlrJFG5a80anUOg/mSOZ6NFO6b5Efa05w/8mZpeVPRnNU6NTk7F6NpT6EW+Ec88P/VyyjSQlrNAVjRr1aKHKS0eSKKy2BuH+9mBjlxvOCmAIzRNO02NlWYiMkYeJsvfxFuySUHowdDkgwv8r94rKZJL4HGBfCAXIwAzDdwNXmRxs61/HISUNTGbZG3aXRqNmhuUlR6WUk0aJkVZX5KireuhDu22t6uP/B03lZ
 2aWRspms
 agTGh8IIf7dTKgsbKMHYkL6iNK9ijCyXlxrRazGy/QwxGmI7NL13LHs7XJy9PO5je6cLmnDM2iSQlOrZtmUS5K+igsvahXP8ssp0HlkdXWrdMu6bin2Tr7sl/j3xQVK83G4o15DxP5Krh1a4YiMfrfpgCK55gETn4F5UDRSLTN1w9S4C7EEqLCtxSKGZo8BIkyBZGOpZyGr0SM5ZAOHrIeSdswqt3L2FCGK8juDloXsoqbnSjZE8vnQgCOF5bzjJdq9Tj0adCilb8qgmXZu3iIQnVcymCBzkpbA/ux6O4d3/htRBt+3R9Nbfu0XXa1g5bp+k+na66Q29YpqMbKT1aHQw5G7xTGYyVvEHhr+SnWWp57YewjuIJi7GHvVTcdzBG8ScYvKSvuVvqjXq5CmPlVKt1l6ipdhLcnRm/cZ4VRBXjOWIEYNXfSj26UKQ6J97Xg5EIHcOBDZi6F/6J7lWjmO4QvYOv+3UrzweyPYqtuJZzaoY0gs5pJ607UUuGEnhBWgQX7yabdM3xj1Haf6CXxSGjOlwwaGfZpyGWXyVF3Ls4KJw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:25:53PM +0000, Yosry Ahmed wrote:
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

