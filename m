Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78114606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l5mGAexA
Received: by kanga.kvack.org (Postfix)
	id 604F86B05B0; Sat, 28 Nov 2026 21:13:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58D7C6B05B1; Sat, 28 Nov 2026 21:13:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47D536B05B2; Sat, 28 Nov 2026 21:13:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D150A6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:13:23 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4EC2DA8427
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:13:23 +0000 (UTC)
X-FDA: 85486534686.15.431AABB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8B0F0A0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:13:21 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=l5mGAexA;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795918401;
	b=nLxCPhA0pvJd78O/om/4xBJ1MKSYTVZwxKUvjaqjuT8usZWXKq3HjvXTEWAigLfZA9ChRm
	U5lNfWD1m8Y7Jp2u8JBgO3nn89do/SHiZNTR2Gqf7EIkJ7q995KKmA2XKy9SwhabU+6y1Y
	RHbCrWPwaHrsMCfp8v2wa4Dex6jpRRc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795918401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u5mUywjDpB3hO10gJh+mJHdCwOw9pKzKfIDd97Xr8l0=;
	b=y92pIQNM+aGAta4aHCIUI3Czm9fwMa+L6HfkltTub2xDUykLqdlFdAoROflzIkEteNZTmr
	u6AYU3oKQ6JrECGrNay31Id2Q6TWOJlM0OnZPWCO4XAjZIa8fmGfjMWfPOp6ubhY4LRA5J
	wnuSia8SbLKFekc9bbSVpDBlnVCuQVw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=l5mGAexA;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8115D60CD7;
	Sun, 29 Nov 2026 02:13:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F731F00897;
	Sun, 29 Nov 2026 02:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795918400;
	bh=u5mUywjDpB3hO10gJh+mJHdCwOw9pKzKfIDd97Xr8l0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=l5mGAexA0TWsEDjxi4lXEo0gNZBIeZs05nukpgiMtWaMkVYXhPbmvfl//S/lNFREE
	 kIo9dRIhLjt0iNaYsOQpDCABueYKWbNJZlde5J/EqfkCzd+jPk00AXPpaLjItMcmZq
	 jX3Y9X7Du4OcixlUwBoLYaJxD39fYeRPFq0OEUII=
Date: Sat, 28 Nov 2026 18:13:19 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Gregory Price
 <gourry@gourry.net>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: escape the space in the mpol mount option
Message-Id: <20261128181319.fefb285a551d3e477a38237f@linux-foundation.org>
In-Reply-To: <20261128233747.60722-1-evanfengff@gmail.com>
References: <20261128233747.60722-1-evanfengff@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: hozsriaapkcpfzwtebqm65dgr9wpppt6
X-Rspamd-Queue-Id: 8B0F0A0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795918401-628649
X-HE-Meta: U2FsdGVkX19p8PaiyD5ihiOlQ5k5R1LCXY9aWoM1/OsPGCk8OE3TviJd8q8X6MjfdeZjBaw/uopVw8ChZAmLF/NaQdw0ahoQtvfhpd8GyjUlJcuzEojbqmuocDQpsfpg8dLMv0a7KI5O2Di9t4G0UTZEVI8MAdu1ObF/wzva1T2gq261NdFyQJ+Q5/I5ZX0rXPqkBWHGpLLlm1JyilIgm2ap4/F6jRoo8UD3LnzLlaJeNqGA2swfuyU6Y9ovf83zpzyKy75VoHrqAY8r44XxYfpOA79doXz1qksxeqMiZ1MJ2S1Wp/Dq+0fXK97FnZ8b8EvfcA91ObWBiN61Q9mrccrd0LaHWIXbBYXZYgjD3yfTbQycRsAlCL5JFXOG/utJDJ2KahL3b/RwMnR265GCPIeo0KGO7+VX7mMI475cyHNRVMoN8sCM84WEKyZydylJQAkvBgZP1LdSszPxH25cjTENrol4t3rUGJcLTZya19P91swPIl7HQkkeUn/C7NIUCvsZzA4rVgB50VuFQpSg9UjfivpKjhibFyzJEjKa+bz8j/E5t5DILnub1GNMPjxC1slNYh3IKpCk6JXDwoGBCwGB5jMIXkmWx7cdHlYXp28fO7ERV/brCwj0vMZXC51Vv/tzYrGwKuMwVwM3tbDtUA/twXoXP4XAkykG/Wf4gNACvKAmW7UxvJqZhR5jqHCMAWbc16slutqOEzawwPNVejNwolc8ODV5LWWYKpu+8w09rexW6Kz7uMy3ZRWSor/Wb3qr+BlhUgL4+k3fa3RMdJSF7yTGbxzR0lOzZkuSw7QH40mRFN2NXprNUapk1lzK3wJAJps9Gihp67DTbdsq9JzGEwqOOcQJyK8ejUnE552Rr/PepTY2Vx9trAB/BkZ4f68wNsiVpyDUjgOV7/Ic3C5U1VqXsGFfB7EyTPMWfGW3rIbJ7c/1MWysKqfWtqu6kFtJIACIYRyyQ4YmWf1
 oUFaq/Vd
 lQ20ts8k4nCtR8ap9bviK6zwvuLFxnFlkN2cL91goD8ruyP8FIrK7LpeHaH74Bdd0BaPTT8mRweDXGhYfSX3C/AQyzj4Y8KgtYw4M0PUnLuj0JoUuNipEp/DlzADPFxNyJNmmjDXcgfk+sGH3pTiTRNGhbFcKBxf31bvqd15Qs319wYZ2tgyxpMUuqXrMY6dOE7r+M7FJlh0xKynNcLpvmoez5wqXjdKB0DWc3ZAhhJXSDg/7y6dN0A2LQMC81xt1nE9UbzN+f997IGOchfO5NDmxgvlFiEfJLBtYlQbaf5mdSsC6r1dFWi4fo4K4Z1BmomCuFpD+0X17pM+9YNpU4Z3ZDbLu12BYQJzRv33VZMTTaWlqPDxUF9R2gPp/INRfDx8PHs37+JFkxmhSVU2xB6rbHpNcyYfTA3efHY8VP8tLhXLsH5OUEsOhtseJlx5HwQeWw5VqRkMT3J0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 15:37:47 -0800 Yifan Feng <evanfengff@gmail.com> wrote:

> The policy names "weighted interleave" and "prefer (many)" contain a
> space, and shmem_show_mpol() prints the name as it is.  Readers of
> /proc/mounts take the space as the end of the options field, so
> mount(8) reads back mpol=prefer and an unrelated remount replaces the
> policy:

A little more info please.

>   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt

what's in /proc mounts at this point?

>   # mount -o remount,size=128M /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0
> 
> With "weighted interleave" the same remount fails with EINVAL.
> 
> Escape the value like the other fields of the line, so that the space
> is printed as \040.

and what does /proc/mounts look like after making this change?



