Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E975B606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sZJm2Irx
Received: by kanga.kvack.org (Postfix)
	id 1A4EE6B05B2; Mon,  7 Dec 2026 04:05:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12E066B05B4; Mon,  7 Dec 2026 04:05:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F379D6B05B5; Mon,  7 Dec 2026 04:05:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C8CFA6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:05:14 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5309E8092E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:05:14 +0000 (UTC)
X-FDA: 85516602948.04.A83928C
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4F0FF140003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:05:06 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=sZJm2Irx;
	spf=pass (imf26.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.130 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796634312;
	b=MEJ0vFlXuEPHGFBmH3hPfXo6rpjpZ14BZIW0cPHopuvxdLHtlpsb5qQgFrLrpbhELfBSd0
	1PCotb47XSF3Wt5gUYaGewPCW92GnwvoVtW3ZS9ftI9YEB2bITkena60z0YD3K+heKh1Lc
	cOm9G4qjQPdUWcWuSxhIN3oWoL9Z5lM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796634312;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vc2FVF1fVClwcnjxW1ox1HjKh/3iLWHKwDg9KebsrCI=;
	b=x4vMGKX6NCfLLs1yVu2l7X4O5fgVlpjN2PrvHf+BOI1rT0Zu8d25M2Y9Ll15puIEkeIQen
	uLBIebjFCFzvIdceWyv2+4slebeIg7p3qXKvZu9pBOBTIln90OVRftEw+4GVGJDF5+S6dM
	+1kPpeUMRkn/91zFMiWAi/d/rins3UQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=sZJm2Irx;
	spf=pass (imf26.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.130 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1s9u0y5fYf2j+RUxasyeAFR3CHoAUXnyMon2b74OXiQ=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634304; v=1; x=1797239104;
 b=sZJm2IrxoptsdIOe1q3EvX17B5JvM/7BLj4mHpkOR3CN6F+PoZ5MVDoKzSpYKltZyh6DB1a2
 l7SU8Zuoq35J0dGTaZmDYKAsp01CXO5vwZbEPMnTRqsrza3VQ1zP6ufqK/AY+BCEoWN7arINuQE
 OA57cfySxdupVdVhHBZNW3knsmkhbNMDHOW0Juv3jcaycheXcTc94EeK1QQNo0sIBrXKhTEYzgy
 lEbwMJpHvkjMSuDcqZ7uZH6GVZ2aT76P/SZ9GKMegGt+eH3hTRkYcACjDoKxzJmQu+wrTcD4ZqJ
 wPIaPz9j09QXcmYgEX/j0o2/GfVWYK+MsCCzd2zfQaLHA==
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b1e1fca205e99fb7;
	Mon, 07 Dec 2026 09:05:04 +0000
X-Mizu-Trace-ID: b1e1fca205e99fb7
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:04:54 +0800
From: Weijie Yuan <wy@wyuan.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
Message-ID: <axZ2thm8cUF6cuVA@wyuan.org>
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4F0FF140003
X-Rspam-User:
X-Stat-Signature: bwo8fqmgx9w8xcewy6gfgqare399s4tc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796634306-507181
X-HE-Meta: U2FsdGVkX18yCZ67JA3pErl1h1HCfN2KQnlXKNHKPz1WuB0CYC+wLcMFWE1zEUoPHodD7wfqZeQxunZdOve6oIN04/y8JfJylymtIOTHDH/voCNeStpbjnNCiM9bejQ4yA98LFR60zquJXqBhPhjTkWTAzdbNVhFXtFN979XqR8USvKSOIHazSXvMi0Oqe7Kq3J4gMdYtVBRCDv+YqfDlwFosuRF3z30Y4jU2ZrLDppmSRPK0a8fozbvKX5DKRB2e8U12IXALeoCeomqkpEUl+e5ur0QxVMGBn0gl1oHVTrq3ndRWPVbblceKmAhVe0S0KUvGvaDl1qsTG0JfatFIQze87JbeDxWnQIbijhf9ai2ntZZBOjjRzkbvCYQY+WxYjrnFqoZTWUwepsLyUvovXpxHv2UE1aAWrK5+brRnxQkkTAi8DvRIkrApT1L67NXmFpF7iomhZGdYbPlluEpezwSqGVKfy0nkXhABO9V34gVcRIgeNHtJlZYom7laItz+ci/n+/PFECIVtJEAbxozfE6imgeVgbrORfSGMa4WTUK70aKcoc1WOy8IsTke2zeCQSCo+z+6eaNEHzV+OFJV/UhrBDs/quQ9305JcD8yvz4LIYvqW+jqVjazaEBagqo37R9bVzysVbChyf6jNuUkoWenwpZQqGaiBYC5NfGgQpCsRaHz/eW20Vd2O1n7oPJuFcx1d66qWBgxVb75jbhwI+8Y06uoF4gBDcft7yEydKtMfD3OH+QTdbU0jMOpqo0iCk9yBfCAL0gHQZdbzT9uOhJGfJJnOCdB3Q3uKON8uYgKidsePT7AWUQjxPYFdbkifXPaCjTj5lrA56Ku/xD0Tt+yscns9HD7Mvye2+OTw3jvemZuD2q/DQgf/Oi3FIxxU94rDI4bmTCoZ03XA0zeIjD0szy9Y6QkFtwdrqBej00JG4ebNWnJV22m8ausehqRPzGmM/NuTWxJyF6Y7S
 w0yMixQt
 eRFO4UQVKiawoHlG/2APzxWL8eDYIregzUFN902eL0NOsR6iT3VVSpL9GKi5SAG49onJqTLUPne590S3/B6oTNYOqRRpsxyBiM4s0tuvwBlC9rM7zOlr1nOIB4T1w4kiXhsrVX1GuOoYPSZkPF7fiseRbX99c6Rgqokxp1PL4YAwmzkU12l3ZPAfs4jS3WRUBigVSj10tubu0HDH2Fq6lvbzkebkWSapjDPSm4f/wEEH6GRlPDjKtfgAj/19Zi/kGvKVZqO5U/UhnK66gXIeGVExPItwL9KDft5YqyK3kQ8p901HGIzki4koarU5cWjJ18RP900cDrYMkInlyiLROyjEFvnJyZm47t9pXRmcnMWFEHJF321KreGndlCKiv54MkiSgfzXSbHsD7BGatDTbGfop3P2zwPMZvgMpGUsWXIs3dx/J0qh83OCjUHFY+9OBL8ivmX7y8Fdh22Uk2JnlnMy7BHxTbV9yBtUNns3tnJdBQpXxoSfrHOlUAWtiBU1fE8BppU/6f6F0lukyskEer53S134Pgf6pk7EuWxWW1GaeYYwLTNE+SYoTsFuWKO2tYQoSJj57Ym6ru553TbCz8Hd5UyVeMRiZ/C0z8iJDmr7lTt2p3W2xpgX6lG5tdbHdKX78qZ4uBTiVA51+4Zf2OF1yLKpea+BOX/pUhKK3ESdNQJA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:51:06PM +0800, zhaozhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
> 
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Thanks.

Would you mind changing your signoff to

Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com> or Zhengzhuo Zhao
in your v2?

Even though we Chinese could tell it's a real name, we'd better
avoid causing any misunderstandings.

(and also update your From: email header together)

Thanks,

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
> index c0c5d8ecd880..2f3627bc3dca 100644
> --- a/Documentation/translations/zh_CN/mm/memory-model.rst
> +++ b/Documentation/translations/zh_CN/mm/memory-model.rst
> @@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
>     NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
>  
>  `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
> -大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
> +大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
>  
>  * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
>    `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。

