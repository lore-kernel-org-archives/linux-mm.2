Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74E8F606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kp/PohgA
Received: by kanga.kvack.org (Postfix)
	id 766616B05BD; Mon, 30 Nov 2026 05:54:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 715FD6B05BE; Mon, 30 Nov 2026 05:54:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62C156B05BF; Mon, 30 Nov 2026 05:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D0906B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:54:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9AF9A1C4350
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:54:08 +0000 (UTC)
X-FDA: 85491475776.08.33A087C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id CE8144000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:54:06 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kp/PohgA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796036047;
	b=H4RP/tpzfR1kCnSbOesrtOF0Pms5k4sl17M+35yGl1wIUN6meimfAuCB31sSWtgMt5l8zB
	KAaiPsNmNlwRl4WfMZ4pR9ppnl0xoARm0y+NVGnJwufQrjsXVlKscsaRaPO0VYNL5GQVuA
	c/GAhpWTJOAfGfj4t+KByqXhexxjcAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796036047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2utiipQAnWkUd2/afMMXvon5jmU+XPF7G1f+jmUk04I=;
	b=3aLDxR4qmfknTUFwRws4aR6wF1oexpThlKTlPVcIJdPztNm8DvsafbY9pCgso/fZrxz56l
	OqpLWYpLZRUfC19fX2CmbhnTkVjIYH0knWMgS2R7g5OCYTIqq3115AZ7u4897ddPqY3goi
	LIn9CLiFshw9SmBTQjwD5/ZDNgQBsfU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kp/PohgA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE02C438DE;
	Mon, 30 Nov 2026 10:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1B01F0092A;
	Mon, 30 Nov 2026 10:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036045;
	bh=2utiipQAnWkUd2/afMMXvon5jmU+XPF7G1f+jmUk04I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kp/PohgAx5FTwAHn83eE3I5XPRM+EzAe2eRgGR6sYYTD0EjTd/ivd8PqL62btrbe7
	 o9TXLqlyATuehQZR2abM0kaZB1KuCj5nyS1LZg79Twm2SWYeK+J4VowayoWrOgPwhs
	 Av3l1UYvRPwRTxoTiHerjvIdBRuwUmbb3si1LEbFcX3gqLH1OqmqIfXCkqQquJARlm
	 EJhtruJSEKUNDHnkT53QxdKp/gEWL06P/+rKB0fK4rORuNUKx5YbTN1rqlKkMb0YsC
	 hPFmKLNgsxrVyLVFt5K5Y2sxnfWRNS6gxcBvUreZGdGXT3sPtcLxX1o8FoK0NfpNUx
	 n7HvPL0rudZPA==
Message-ID: <4f4900ee-f8d9-42b8-87a6-4fd9f5ebdb03@kernel.org>
Date: Mon, 30 Nov 2026 11:54:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory_hotplug: return early from try_online_node()
 for online nodes
To: Qiliang Yuan <qiliang.yuan@linux.dev>, Oscar Salvador
 <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: CE8144000F
X-Stat-Signature: tuyy3f9hm3x6fbcyiq7r8kgb47xdab1u
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796036046-512606
X-HE-Meta: U2FsdGVkX1/wqD+0a9DbYoa8oQIp3f4C3xOV+1FMFNnZRWsEdyZgkzrJJQ7KmENxtSiGj28Vj8vTzaq/nJZRF3HtSXp/7+29szTfxwFMlsbcocfXUwXsfnt2wiWDcr4imuJVI4/NN7+1xskuAjB9dL7ccG8TqGym0pctdoiQO9+SCLf+a9bS+BulYPI5HKNauiTedoighnyo8miIohpIbmUl8Ynk2shdm1grFdhZ3yMKxbJORZVtAmG+HJA4qVEuWNlk+Q+IuvJrrsINaf3X6Fwkb9q7IpODKTE4jz9kkJPehlLaaWirpYQ1aWduDp3EEPgohra+UGIeTdZiD+Vvqe7xYAXEAbIt6eYlDwMFVYHDD8E1Q1p5ZSshtVlDtSFXLzpVMouqa1c1FtwMr7zrTjXxRwe+a17vz5fXFkBoQKlVli5S7M09u7JEBuaiww48jXy+iCa+iuIhO0h87sZVBvWXAU/uUBE87sh/NvClAxc1CgB6KU8HOET4dFIxiAN5LcFB4dvk+8f6Y8U0yZ4f57DIFlLiQ6+wLZyXXwkehO+Q51gzGIIFhMfko3NOERBl2iSyf+zYLN5mZrjbGbfNiNNTB70eO2R/vyYJAiKbtCU+cs+4Z/6MHTbBvzi1RMbI+6ln0r1Fd736wHoTyM+ygQUYxyFpP/QRv6prTPIGTzItkDpzGM77W2NLosLngP4orXHhxXB9B9Vd/yWQVmiZw7065MG3hXUWgKUyTAeL41JyofJ9mg44lHOAtHXmV6WQq/DDsb0MQbmplln3Z4UOGDNVERbY3T8VZZ1uHm4HWPP/CP/F4IS+cpcXNny8kVdRi9g0wFiAbH1FWJmigIuf9oJ46TOWqHlz6xlvIQ019NHGQ9STnYsvtE4WcLK61NFzBPtdjJXEJ4Td67nfjEtoorYC4J3HBt0RKtpTtTXN65bGt5MLT84cNn0QAIuqTI92P5A7qkB0UsHANfme/NR
 pux+5vVv
 KrvGPf/IZqd3C1Ej38oeOeZL8LNS7zeC4eioFg5dAb43SyVPUiGi/diIbK9u+Xb0IQrz9bDJrLYPuXqiV376pTQvVprwBfOUed4RFopYK9y+Cor9P9RaSDS52UHIckubsOq6sHn5hhagdufGSR7hyh0GS1eAcSivWcRzEnRRn0YLfLfA+jSwkqrYUgr3drO0ySpN+PiQIvv0SScUKg7PENglKyjt0qBkjCo01nujngvSoTTWcmU5OlZHC24P429xIwBx9U3XdjHTR2AVgBxqaXGmZfWuDxq2ivh1S+bVUSAcda+2WU8QPAJDW0IHHXSa3VuGVRqLG0i3UNsrQ2Eb1swDmo/CAVAI1xmJ2R0nHSNmBI8UXmsegcr9WpxGsLK4TBbMAJ7qkOa6mWdoZyA/I6b3h6UEexuZxUQtQkU/cLSNZ7owFG7iGDmt6yg2nSoKAHT8hKahQ/pon3A5K06/pll56wgoQ6l2D8izFNMv5Qv/ROX8ASI7nXIyj42dPjGUSF8Viob/ACELLlRemGFT4EDfnz0KUTKpvJWIbXuzAHqIVUQe4R1unCFdNmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 07:37, Qiliang Yuan wrote:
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
> Check node_online() before taking the lock. A node with present CPUs is
> never offlined, see try_offline_node(), so the node of the CPU being
> brought up cannot go offline concurrently.
> 
> Onlining CPUs of a 32-vCPU VM through sysfs, base and patched kernels
> alternating over 4 rounds of 5 runs, median of the 20 runs and
> interquartile range in parentheses; "single" onlines one CPU 0.3 s after
> taking it offline, "16 in a row" onlines CPUs 16-31 back to back:
> 
>   case                 before (ms)           after (ms)   change
>   single          24.8 (24.2-25.9)     16.7 (15.9-17.3)     -33%
>   16 in a row  143.1 (139.8-147.2)  130.0 (127.3-133.7)      -9%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---

Makes sense to me

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

