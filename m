Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10C72606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX
Received: by kanga.kvack.org (Postfix)
	id 06C836B05B2; Tue, 15 Dec 2026 04:50:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01DAE6B05B3; Tue, 15 Dec 2026 04:50:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4F2D6B05B4; Tue, 15 Dec 2026 04:50:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BBC0E6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:50:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5D7EDA06AA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:50:02 +0000 (UTC)
X-FDA: 85545746244.05.413F2D1
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf17.hostedemail.com (Postfix) with ESMTP id 32B054000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:50:00 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RnNz7oBX;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RnNz7oBX;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf17.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797328200;
	b=LBDEimQchWrDBjmcm+liPxikPP3SARaJ2xxwT7hDVkVzqbIYiOh5qPwtAJUXOEHgN/ZuQd
	KY/7THmvlUQZzlv5inWrS3tNTDCgKTUzqe20q3lgQwp+5ohcebZazfFKtK3jnvGR8o18yg
	2Iu0bp5rQhozgWuyLqHlF1IJkgPY1a4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797328200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=s9xFWR4FYAb75thc/CK6hY1OMezimhGeEMn08MAwl8CmR/eEPRo646W3knhLfSwr4pExKF
	6xYDLb3hmi9mwAiUmK7W14iE5lWY+xsNIUNws6cgytUPg6DYPhz0lo5kdi2awlLlwEB4JH
	y0FMIn0hs7tJRb7fm7T9BfgzyF7DtDE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RnNz7oBX;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RnNz7oBX;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf17.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2ACF3223D2;
	Tue, 15 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328198; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=BNgUEzEttpxtZgtyp26vR6Akrmco0atLNWCrnNApW0Akm1JmiPOyBIAAbf+8bh7JCuiFBu
	hRKFjLnOWt6sa63SsCpgG53dZFWloXE9ZJoMBRJxpwQirWSHS/eWLKU8gtueKg1UUe3Meg
	csNrZtoL7E5fGAVG3OkYYnMTxjMXTMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328198;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=RnNz7oBXIv78v+teqcwaqOy6vg/+1Cn83DsV+3O6ixKVaebgnAMfqWsgIW2FVV7NQ14f7B
	uvsv9r72s2ohJOBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328198; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=BNgUEzEttpxtZgtyp26vR6Akrmco0atLNWCrnNApW0Akm1JmiPOyBIAAbf+8bh7JCuiFBu
	hRKFjLnOWt6sa63SsCpgG53dZFWloXE9ZJoMBRJxpwQirWSHS/eWLKU8gtueKg1UUe3Meg
	csNrZtoL7E5fGAVG3OkYYnMTxjMXTMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328198;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=RnNz7oBXIv78v+teqcwaqOy6vg/+1Cn83DsV+3O6ixKVaebgnAMfqWsgIW2FVV7NQ14f7B
	uvsv9r72s2ohJOBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CF0CE13408;
	Tue, 15 Dec 2026 09:49:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id H6EGLEMNIWuFOgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 09:49:55 +0000
Date: Tue, 15 Dec 2026 09:49:54 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org, 
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	surenb@google.com, mhocko@suse.com, jannh@google.com, shakeel.butt@linux.dev, 
	oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, 
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ayEM5LvknRG3IQ9k@pedro-suse.tail5790ac.ts.net>
References: <20261209214808.21440-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Spam-Level: 
X-Stat-Signature: af58ojpkfkqm7wpzt4zwynktpyc5mcbd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 32B054000B
X-HE-Tag: 1797328200-251419
X-HE-Meta: U2FsdGVkX19eVVv8CBUM/JMk43eoAzw8RaLPzgKRlgFoCd07b6bwK/8kEOuNHDwVVhlPKhsXaiMLcsvBdqkseCzcA9MPXokJ0qv+NBiZzGTuWjwBKOsv2NELTgmS6PHtg77U2klMRpENeFd0cq7hoR9wHrXcvmcvT6NAqA2V3aSJgvjjJp8LZCfSRYBVprbgKZxAippdhlrZey7oYZDiC9Saj9zkJPeCWHeuNHhZccdJu5Dmmb/gkAhp2ik/UxMsWmpQkUmy1S70zDCN2FY18GBhFy/s//XwSNXOoFg/XkbqXygVfSaeDKK0/SRF1/LAz1QIJrc2tUwUipGd8E9GI03Kfg15uqrDBUBySKa4f3Yu1JFQFKvxDgrxMCYMF4nocQ1lRCXGw5BoCpCITL4s4SSE5UZBngPB4VVc3RzoyCaNpSQ5nqAaTxWEtppb93pE6raba/5YU+uOKyZC3NTx5bxNHfzcTqz2FCGYOWkLcAMYk0O5Gi5emHL+8yGt//DnqoKJhCM1DxiVe9y5w2DG08nzRAiw2LnHBfi3HYa7lTHQgWsNPu8Vek+4r7n2m5CmOabB1mqHumNpvmuMogdQxniKBx2/oeh+3X7xZVs+Ix5Hb3cjfBSWOSGy6fsQ2gC9kxMD/c/D3KPhEeMj9fZ95e6iUz1VCqU4A7XX8O9xeNM1NEbCDXI76wTQafkCoZ0iSnJ64k1Ukq+CZBC2xMsMVIzjgjMDvcqdLZJYZeQCYhpBmeVaeoP/kEPnZhK+TMJUUx2L6up7Y9yrsE6jFaMe+zGf9q37/nfC471TyUDLZ4Hgh2cNXVUha3SHJRS1m0cRnzHmo92feZh09caxNTt1hg3mHSwmKLbdaaV0OUlSBoKf7yUTAwBmAXZcW5KjI8ivBLEIcWxYN31BH02sUyUbfX+yKMSIw/wjMbgNkAp61R6fr2aaTs3PxWucJ40Zng9j9Uaq+pU84r0a2XwS2GJ
 Cuo+vG80
 5BOwmUJI4hxIN4/nh2i4/qzstTuSiJEDZ45vwZSNrL5kd6pVlfqOsEkRsFo0RPvddGFyOBgNS0sboqGXr7Nuz1k4YMQarIt05l0baN/wmbbH6sE5OQY4i5UESyXJHfeyIIaPbgOHgL2QzB1FWbXdGog7JByMItewKWTyRx2OeyzSWgATFn2wv5uOYDja3R4nEo/HfYRVjXVua/2XHxp9mzu1FGQTCv7oS9sMslNaFX0Hq8c+P8tIIMF/lkZAUln023SqMH+wc+oUzMOt9MK+S2b6ZAbawYdTSKkBHxkmzKFlmDVAJu1A4RsHmO5F3RnvE4SAQbTr/jJPiqemESdAjhR8752jbTrgEK5mlIMCqDCqtlCs+EKGSr/GYiFqHPFX3N+3iZoZH0IfK1cL9TjMd+QPnL/pymyCuEnkvR5lA0/d9+G2NxORGJVsfeJOM5FQOUquhB7OlZJcaQPJRyzMo52IPR/iw3QNg8nBglY3eEJGWNGk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de>

This looks largely ok to me (particularly as mm_struct is already gigantic,
4 bytes won't matter). But I don't think this strategy scales for most other
kernel structs.

-- 
Pedro

