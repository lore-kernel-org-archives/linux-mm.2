Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09A32606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:17:35 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id CE37B6B05B7; Mon,  7 Dec 2026 04:17:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C946D6B05B8; Mon,  7 Dec 2026 04:17:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAD3E6B05B9; Mon,  7 Dec 2026 04:17:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 92B0D6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:17:33 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E673C160930
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:17:32 +0000 (UTC)
X-FDA: 85516633944.08.C9F3AA8
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by imf09.hostedemail.com (Postfix) with ESMTP id CCC6D140008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:17:29 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of dzm91@hust.edu.cn designates 13.75.44.102 as permitted sender) smtp.mailfrom=dzm91@hust.edu.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635051;
	b=2IBN7a4IUpvr09EgSAQuNj8LESwezRvu/GXz0Lnqi5nzFtr4zn9aRKMWJW1/+x+Vrm21zC
	6DyCyrMEiHA0NsiQPG3bMHpxfpnY1b0TPSi2fN+D4PDpTNifJO5bLrpGL1timpB9lU/1Wr
	2pGVgq2cwFkgZW+aFCLEuVHizJfZyDk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xzRnLpLMprwLeoFrJFoZOFXo0nIu9Q/guCAfL3ildCk=;
	b=wx518GT13GsHUx0MY4LlSFMHunyc/3SuLk5ndTKLZa5Z94abvWndxkmfFj8mkQi4iG1swI
	qb4Mqt8gJOa4HbGi92WA0v7Qw0rENzi7XK9ghAFYxcYa9ScJQbqu+6BScF6C7GfvxTFEhI
	xMvr9UOD18J/fLAH7ZhOAyNDNmUIknI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of dzm91@hust.edu.cn designates 13.75.44.102 as permitted sender) smtp.mailfrom=dzm91@hust.edu.cn;
	dmarc=none
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCGzc6beRZrLiddAA--.51319S2;
	Mon, 07 Dec 2026 17:17:15 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXQReZeRZr4p9MAA--.58895S2;
	Mon, 07 Dec 2026 17:17:15 +0800 (CST)
Message-ID: <e6fac9b3-82de-4b6d-8d3c-8eaab6ae20b0@hust.edu.cn>
Date: Mon, 7 Dec 2026 17:17:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org,
 linux-mm@kvack.org
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMCGzc6beRZrLiddAA--.51319S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1DKr4fZw1fKF1ruF4kWFg_yoW8Xw47pF
	WkK34fGay3tryYgF4fua1DCFyxt3WDGayUKFy2ywn5JrnxAr1IyFsrKr9Iq3s7XryxZFZ8
	Xr4rKrWvv340y3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBGb7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74
	AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74
	AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j3WrAUUUUU=
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3ka96jgtfpypn8pnw3pu81n4nu3ajkpn
X-Rspamd-Queue-Id: CCC6D140008
X-HE-Tag: 1796635049-772904
X-HE-Meta: U2FsdGVkX18xI1Ddzc659GV0/85/1Irz5Ke8gJIOii5fZzbttlmwhdTnU9S7wQQeZXmFQ0A2FudqK4D1XnVlCToYZWfeh1x5BuAJX+UOaF4OzWxJNAsquOjhMo7urNXMxuv2ATCzNr6tYmdfDcytgf7lvxQK6ShLgct/0qkX6lPpPGBszBKxJ+/4gZ5+twDptf0KyDEVSsphC0uTOBPB+/cG5ZHr7NbUW+0cGbssC3lbFvOAVqbU0ujJq2DHdUnBf4AXpDH9YlTRskFvflvf5d5Ae0QLs+SsGdUUT7Q7zdvbLLvT/9MzQGW0AtyhsAnaGpfJDQ+6grwrAfiBX18QNLh4DHzdpAtIFy8wHCQtH7rydRlI0XzKuQnT4mE0ihVxrvN3lIDt7QwhOt84zOZldKgtA7ZOrufFELC8LOM8kCfyyjULq5hkc+sGE8jXrk6OX3jGVLAfxS/4WN/+xqqv9YFKLAwaT+gJ9XNa5EGhjQoX5znytkgJ4eRMurHp+UyczfMmkDziXbdKTk3iJFa/B7CVkGhCjQMFdIyLD2DL8cFqcErNTxsujAbYTO6khp8ii7JiJuHotOGelN6GH9DVfk4cKWOvDk4iqv6n/IjFTcPomC+jQu0ShXgvBvMmivH8j9gPzp4dcGO9ipFywY71NbvmA1gxXEHAOf9o7gaQJSs+D2JJACmUxMDZJRa78tInOzKifKCQBS1eUd4ZADaOkwMRtDN+9oYEHmx/DIaAsdBVysZPoJVisvtC0T+HCiMtNrocxW2wRz8PWaRdd1T7DLfFSSVHvoiv/a7+FltjEe07ik0AXTAI88q87D2+RhrXtFqvipXoWG1NQybtWq31elMRrPhP+yUJ8sOHimABDT0H5eLNv5nRILVL4iN7KBiGwAQXGOOJl3ETcCziZ7Sh/qlbP6u72HdK9eJcX4bgSbHJHSBxYcQMKoNNfphOQzTXyjufO6NZBsx2DjOdI9J
 ToFsaIsK
 PnfuL+3wyY41bN3OusH4QDA1vGJT6bnKBBlJWC2qmgOpEqu8ABSAPUPE76vjLEUuFVDaSlWiW0RuOd02B/ibLXaEx0sCP/Q86JYHcp62RR/Zq5khJ2b6JlCHOIhDFyV3OrxqKEYSqWIMD11hzEaarbBXeKdsbnNBBLfGpjAcWsP6L3cdQ/Bws0h4ehiF5hrNUSKdfcr8VBtMkjZpw0y/MTyl5VeBk86xH9ytjURiMwtqV2QCpN5AlBKkkd4ccZNCXPZnj92QpIjHg6wQrftubASoQfaSuc5vpVH0R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/7/26 4:51 PM, zhaozhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
>
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Except the tag issue from Weijie, modify commit title as "zh_CN/mm: fix 
a typo in memory-model.rst"

Dongliang Mu

> ---
>   Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
> index c0c5d8ecd880..2f3627bc3dca 100644
> --- a/Documentation/translations/zh_CN/mm/memory-model.rst
> +++ b/Documentation/translations/zh_CN/mm/memory-model.rst
> @@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
>      NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
>   
>   `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
> -大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
> +大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
>   
>   * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
>     `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。


