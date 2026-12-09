Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84CD8606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aa4ZIaOp
Received: by kanga.kvack.org (Postfix)
	id 6CBA26B05B1; Tue,  8 Dec 2026 23:10:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67C796B05B2; Tue,  8 Dec 2026 23:10:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56A736B05B3; Tue,  8 Dec 2026 23:10:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26D446B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:10:15 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 518AAA7B02
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:10:14 +0000 (UTC)
X-FDA: 85523117148.25.A1B130B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id B455E4000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:10:12 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aa4ZIaOp;
	spf=pass (imf12.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796789412;
	b=yZokHRjrSfdEg+YcwODIY6y1GNO10/Y/v/h9Hpd6qUYvJIQ0sr9kJDblwSXWfAwgjXlsPS
	Dcd68qFJPBVuLJQtl29zhSq82oA0/lQdM5AClHWvwv/kNp978gS6Is2YRqjvzhlLyoxY3E
	6W68xxT2Lbz3FNNRIHvrFmAla10XXF8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796789412;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XVzEKFocIEtVQsRII68Sji4PCHtfadR/5LZnGl2rFVs=;
	b=5WMyD/Vsyo8AQoX/AthYtC3YjqCTMXP6HQSlKMOXo5jDmaFxlQ0nkW4pJqiC2TEi7W351s
	oGoniVRuuvm/nch6pPOqT9OeQvSq9KHMQVCj1+d09hjCWKcW1focvoD/EDD6QE8BJllZfB
	Af7gwziSCsnvGz72YWyysFZImYqTtcw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aa4ZIaOp;
	spf=pass (imf12.hostedemail.com: domain of patchwork-bot+netdevbpf@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=patchwork-bot+netdevbpf@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3685B61287;
	Wed,  9 Dec 2026 04:10:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA971F00A13;
	Wed,  9 Dec 2026 04:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789411;
	bh=XVzEKFocIEtVQsRII68Sji4PCHtfadR/5LZnGl2rFVs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Aa4ZIaOpvxbUBVYCvtWUrfzIoBRD7BpzvWmO4QzrVcY+eV2LnNWALiYx3g2zRx3kg
	 uqcrVzdtLdQ695C7D8XnrsYqi9AoNbliCpuYQ8EuFKtNYdQ4PfTYqwvPDpyVcp/z2n
	 VNW/qgVCp4zgKp7W0zL/YazcipKJakxdXNMJIzdMCqNO+4I2Z+mSSwFdv/k0Os01SI
	 5QZ2QEzFh7DiHPL+E9O9LKvIYcBtZG1ku7Q/y2u4YBpAG4ius1scUL9yjE+0rqy3GB
	 lOZ5Zu3XHeUg7FdwDCbqKNDvhooYKYUjxR26ELDE/v6i98Ir7jcA6AwGjdZ2BuU6Ac
	 Qt6hX19+ie24Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C613808236;
	Wed,  9 Dec 2026 04:10:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node
 hosts
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678941040.1613294.8313059214206827174.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:10 +0000
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
To: Amir Hosseini <me@amir.fyi>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, muchun.song@linux.dev, rppt@kernel.org,
 netdev@vger.kernel.org, linux-mm@kvack.org
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B455E4000E
X-Rspam-User:
X-Stat-Signature: j9xn1wuowga6mk4etdcqj34e43uwiyos
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796789412-77419
X-HE-Meta: U2FsdGVkX19JQOzp7r+bn5PJvRYia7cHok2EuT8TQ+U8IHvWQMB2WwaRo0/IvHWQmLHjQjKXFSdePJyM9hS2y2inTTC6TupWUT+ea1XjkM6Tgct/hJT49QGzRpFach4Wcwm5hhSmnUbtuX/uLUcRTfi+enX4mv8GtCsKNdG8bzwf+LN85u5vdGGIA1k+gMvogrRqj2qtiLKM537QF94eEhWrjxCm+0FrzBjL4OP4h41tdCdB9eLp1g7Vq9UxzIJyoO4fJQMaoO3Fh/Ir8ANz53VJQGv7TnYE2QtnONBATxdGppTPti3+dSLp+nTtqx0CKVoYLfhbMDI4F1ODWnkkAHhNqo/STn7xbcXIrP9Gb4Rh6fmYP7D0yGXEKewLNN/Kb/Yq3efPGDg9H+KtwXfdnhfO9LjZ2XjvLOoPVo2SPKE3VV50ocR4FTWx/RiVfLZXApHp4JmTBRsisOIkZ6Ga5r9f7d83k+E1r78zJYDceYuifJiNxsTuBGpmew/l0g1BXosNX9uKIMB56PpODkTO7Lg1xlHaCFsVtQCGbwhQprAvIKxqnZAeshz686R7L0ZMJ84nKtQ4PnbMx2QuIZul6E0ggYWRdNPlwhj79UsV0bddP0oQbNtswnLSQ63Qo+u+3QXdbr74fPf5cz06qhF9x//mKtaTzeq686z997R2+l6rcvXUYyJY7aa3/23du9oNIGZvYCyLBdMnGSgniOZ12cpxyANbtlHVsGgSn7S27I2jeRccosZB/rtxcF/5qEvzzksMdkUw7NME0GureGcyBYTxb4uS8hbje53ig5yXVUR8op8i/dsMg4aNwiD7q0UiuH76VbWIqSqxprarw/B3hbf1p25HOMLIKa5TCtTaPsSQp4ZTtDvarVj/tl0hkbyjXPEXesT6yP2ZwVKQk3yEYHqyPXcDQZDuUyC6dS7e/vAsYSfXF3gtxrZsyYqfMy353vdWZGOMwDphDnusyAv
 uiytUhlk
 M9Ir7SllPSupCgLaDI+LTIJk2ftoe9AbJZpWAgWL7SByij//waRzXFKF27L47zvMBOtKe9JrRUCJbQoWRlVSjwhwCozgHzT7monmi+MqC+g1yPcKDxNExIy8K2nDBAPO3KSjYYH7QfnYd7bZDkbPWXeS23VJajK3S/b4u2YZUx4GlI5vHNKG0wjAXRmGIVMi2TbQS4GnsnhuVfFftHW2FvT7EgetC7Nz/dGO0TLXtVFSBmJbwdv3LUpzEbvDno6rZU3hJPQsHNDRn/zGXXjVExJVEcuIonw9ncY9mRubSidP4qMdJkwHZPa8s29mYpZvbAWr7qH/jSwl62pW4zNqCvZKcGI2aG0jFQwkGWpgMtdNk5sBE06B6kxbePIgKTcv3g7wRSxb60MQjkCKVRem+MWhqgtbKV/6YrByFiLdKKjf9msfI07hpG2E/8KbgwPRKdLgUb1IRSp8152bntwRCQHR3miBbY1hUiLzrvqGF1BrB/8LWCOGAq3zWz8JECqSlh+6ry8R2Xb8g+gU20NWpjsCrMclMo9wX86UeJYiF3qFdFBkm9HReKIPFT9WF8Z2r8rfyU4jl9vZ1/ybH8O24juVe1gEbp3ydpI5x0uwb+Ecq5AaHzJyyvKnwUbLTMrVRbUHFmaejoxodi/87kG59tLyil/VzblGTD0wLKRkDaycjh9xN/T3J4Je5sskLWP9fZ2Ymdqyms96bycxwI4vW0A9EkmBNzzxLSnN6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 02 Dec 2026 19:35:03 +0000 you wrote:
> From: Amir Hosseini <me@amir.fyi>
> 
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
> 
> [...]

Here is the summary with links:
  - [net,v2] tcp: avoid table_perturb overflow on single node hosts
    https://git.kernel.org/netdev/net/c/e9d9699e2350

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



