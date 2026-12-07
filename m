Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1FFA606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UN11FgzV
Received: by kanga.kvack.org (Postfix)
	id D0A6F6B05B0; Mon,  7 Dec 2026 01:38:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE1A66B05B1; Mon,  7 Dec 2026 01:38:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C21036B05B2; Mon,  7 Dec 2026 01:38:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9ADD36B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:38:56 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0FE18140812
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:38:55 +0000 (UTC)
X-FDA: 85516234230.03.585DD3C
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	by imf25.hostedemail.com (Postfix) with ESMTP id C43C3A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:38:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UN11FgzV;
	spf=pass (imf25.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796625532;
	b=xKpVe3JqkUJqdd8EvhXNHjg1V1Xsx8cFRFewfpfuFGA9Y2ZxUIQE4/HODZC7doKIj9LqJc
	2QtAsFNFq7k6pgFpBe4IFxqekPyqepc+3/WrRfqGHfpOPoo0EbWJNW6P3DZdqkIs3gSn7A
	J04vci/iBemhQrTNYXG6249fEfiGoTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4DJsKSg+TVJJ7xpd3gA7R9cgZxWWUOXrNmmpaOS4JkI=;
	b=mbiSxZJcJvtH2VGepfIAFK+lXfPIx6QvZIvVUumM5edr5szM3UzI/fehOvr4FOpiz6mG71
	JSo1Vib7mUKtHiHl2OmBNwRvMEe7LPOKXTWCBRosQ+Azbk++2J5qgLHQ4Z5JaciU3PTPFF
	BEmqHETHIz4Z1TpQ7m5rTHXl8CueVrI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=UN11FgzV;
	spf=pass (imf25.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Y5kp/G42C2eGBzh2oOhXOnHNPr5Nzg6SMWmbaam7aIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796625530; v=1; x=1797230330;
 b=UN11FgzVFnpdxN7r9ByfoJG6jCIWAcooI7ohM1ffCLga7rHWl5dBBiTIFPIia3whK43zGRiM
 FDg0DaWX4ZEtYRiv5JTvQb92qBv3NS/RnUGo0LBetkFYSvY2teH+gDHGEJ2QwI4o0JVZ6FxlGVB
 jTkr/S4ZrM/ucax+w8cMMA8A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2916532415933734;
	Mon, 07 Dec 2026 06:38:49 +0000
X-Mizu-Trace-ID: 2916532415933734
X-Migadu-Flow: FLOW_OUT
Message-ID: <b80219b2-a4e1-4490-a834-3d3172a42777@linux.dev>
Date: Mon, 7 Dec 2026 14:38:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for
 runtime tables
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-2-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C43C3A000B
X-Rspam-User:
X-Stat-Signature: aptu1zgbo8xdqeyj5b8jzyo6ezqeot6w
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796625531-952745
X-HE-Meta: U2FsdGVkX19/Kc2ZvcIkbAQpLWI3lxZYzpQQy93BX1olpsr96TD9Z95WFQMgfxXrGyTgcCS/AQ82rwwWoVm6anBOvpDPlmfU82ofGYo24kLOeu/qLJ9KHuTQy7OsfDwtIuCFKtxulPto/RE7BByB69lS1e3/XaxyWXdSCX/H3l6+oCy2OAuEzlRBC3nZjVyocCc5sIZMiTnKxCFcmdTAh93FxyNt/Th14O/c/oNEhTo6KHuz+tuv6MMnDKMBaCTDsXnrHOMpMiq12ZaEWRWvoiMqCMQGQSXC7qQhkFeyRzfgeHokNY0Tzuvgm68L+0c3mNbON9UUyNfyN5NBRh1fRGZNzL2QdkpW3/YF7A8tTF7qSpNJ/rvzGwl6JUMaOtk7iMor6b28VZ/Pc5nIkrqrA/V26HzrLo7AJMpxow5glIS7R90GGFHsGwUwR/KDvcgNqDlCIARPMEYJk+Zm0SBdNvGDNc0U1tCXWTGdNypdWmy+89TfTvHG3rn7RcLLRdQxLGe1/g9NwYthVdV7YBw/TXDVxUIefciIwSXHDowobrCZFucBPnXdFaTOPWuREtQNI0b0cwkNR/PhHbjeKNd6EQEOyoUbXc4QDv4xkTFwcndgsZob6s45C/6tJ3IbPqzqDgUJbSWROUEgDdpMSGHQsjty01kBe7fjnYPbwPAn683UgpO5c1/up6ZzqurEZD++K1htx1nek3nkPytZsLpai3/Udc60LEaL2Cp7DGcvoP5XB+QLEetSR2f9QkT2Y3lVUMUG33jpKd/FMU0pwJ+cppH797YhVMD/8RM0cHlECVC4qTzwOdJjCQdvbieRpD+kcibUTB+8N/1YtWElZvEAiSIMhJtMeRLYbQ786TvyhWxJE3iFjvGkZWucEBQqIcbbJhOM7Qk6HzpOGyFoYBwAxRizfjdU9uWMavDWTp3N9lulsyNpPbg1JuDcE1a8sKbWjuZn5BYBfos9Y+SEASs
 QMbO49Uj
 Sn9cX8K1JavRuruVY1kNP+3TtQIXCN8gNQ0qC482HhwTxvk03V5VFvy8LfYcoZcfINFIzloOOqp5xoAR7U0rFF01jGeTPp4XqmAUxO2/VQr6DauTeOaPfo3qeRAOJJoO6vC/FuDniyI8kcN1xNmI/RFGJ/TpPv/XBARXC+bwmwsGaEPX9GvErJR9c9A7LsNc9/yVrcMCnW3yIjY84jadubAC8LPQe4X0UBenMfaQep8DMGC6n+jq13yViEbuQwwhd0AuQm+hL2ztoe4EgByIWibdnp9tYTn+n492v3IwVEUdHFmVY4Nw4e7gvq0a1IwUYwNZEd/EDbpefBZULjVUA67yzmDk1+2AK0gHH9R6MDhnncGIK3BC4azXqjEXSdYfILSEe1jEU2pvWHQw01468UsRr+RmhKrgUBEiwnhFoJRehfiuUnFQ+etJU7F+XzYZK0U1BiJ7DfTorC9BN0t+R/DXhQkj0dReQL3f+/yc5s8muKybaZZ16ETojg4Qsd6rZkQA5RYclsmwHPYkeG6xdF54hiZ7MkC3ZqxpQp5q5Po+QXBtAF/9IClkU/nSgOUHeDQ6SFHsv6MsTsXxhIHu+P16X4Wa5cYtZ9vX1HmFL3UMk69bohLQhh/MEbw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Runtime page-table pages are expected to pass through matching
> constructors and destructors. The generic sparse-vmemmap path instead
> allocates intermediate tables with vmemmap_alloc_block(), leaving even
> runtime tables constructor-free.
> 
> This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
> x86-64, arm64, and RISC-V. Use the standard page-table allocators once
> slab is available, while retaining memblock allocation for early tables.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Use memblock_alloc_try_nid() to zero the page table and drop the
>    explicit memset() (suggested by Lance Yang)
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
>   1 file changed, 59 insertions(+), 30 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



