Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 210C1606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:59:00 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3A42C6B05B2; Tue,  8 Dec 2026 20:58:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 354F76B05B3; Tue,  8 Dec 2026 20:58:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26AD56B05B4; Tue,  8 Dec 2026 20:58:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08FDC6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:58:58 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 823484021C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:58:57 +0000 (UTC)
X-FDA: 85522786314.12.0810900
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2F1954000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:58:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=none;
	spf=pass (imf01.hostedemail.com: domain of dzm91@hust.edu.cn designates 162.243.161.220 as permitted sender) smtp.mailfrom=dzm91@hust.edu.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781535;
	b=Wjz5NOsaC8KlSZvjlGXYJUk3ldiKwe7NJCheddSFwuI+7+IWxLWSnJXphksbCz5p1h1iXn
	3bVwUFdqMtJb2LURAAVYBX0RzcXVgMCZxe0W1p8anpavQA04/MtzGC1GFLLSEmEBGk+taZ
	0himvqnSMla/Pw9gkPV4QQDrriLW/T0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fmj+leDTtgc2Me5IlSANRBF9QOvYkaj0NxoG7p/ZAis=;
	b=kyRnBj6fIZBDv7NGv4bf0StaYp4FcB2PJti0hdzMzzl14PTtDouLYNs1n++fp2sOIOz801
	y4Ji5mneEZdRbdIFAx1xkzTtm/aFclItIqVXY8FnkB2au0UUqlocbkKl9LErbM9ToSzhMR
	T9sRY0oCI6TX0E84+CCgYf9UwiR+8tM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=none;
	spf=pass (imf01.hostedemail.com: domain of dzm91@hust.edu.cn designates 162.243.161.220 as permitted sender) smtp.mailfrom=dzm91@hust.edu.cn;
	dmarc=none
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMB2vM3btRhreUloAA--.64716S2;
	Wed, 09 Dec 2026 09:58:51 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBnDBbZtRhrcbhSAA--.53565S2;
	Wed, 09 Dec 2026 09:58:50 +0800 (CST)
Message-ID: <0ad9e67f-6d72-415a-9870-755bbc9a79a9@hust.edu.cn>
Date: Wed, 9 Dec 2026 09:58:49 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst
To: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Alex Shi
 <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Weijie Yuan <wy@wyuan.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org
References: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMB2vM3btRhreUloAA--.64716S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFy8ZrWDGw45Xw17tw18Krg_yoW8WF1UpF
	WkK34xKayfKrn0grs3WF4DCF97K3WDGayUKFy2ywn3XwnxAF10yFsrKr9Iqa97Xry8ZFWU
	Xr4rGrZYv340y3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
X-Rspamd-Queue-Id: 2F1954000A
X-Stat-Signature: cpi1kjhxkjyte5e1m3zbm15jsn3apk1b
X-Rspam-User:
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796781535-694825
X-HE-Meta: U2FsdGVkX1/Xfa0ztqjkZF7VpbdjkUIPz0OjSvWtVMxcqBBC1OTo6YU679qQSjWufFDWkITJctl0JkUzGU4tlGexBBGUDd9jthSXAXy3C5oVHSBUDPYkc4LTak6rU0C+Hu+8akrlDX8YCvmF5yM7RqjGUJxTQIqEfPXIYZyw/82NwEMlZ/5H50BWE2uM+l6sPm9VQI0lFpkDs7bd+YxxqusJ7VxVL90/ZbUPwNImq7sUDlMxjgeWkZehlNbq+elDTB0LlgvVpAG0Dtmq748vBMkXS3gzaTxWIQ3c3SasLam3dbgOIuFsAP4uOCjgPVv9BOTOKYqNAF3vXtle86bO+2GbnF2EKB31z3YlQohy3iQR0WfpEchOrsR3mxtZRhhy0VMzBBBSRzufO7r9pXW1h28iv2mDd1an+ETMqwxadQ4F4//sIf92fbDRt6p06IvLvj5LNCgs1015OPeFPVc8coa44G6+l5FnexyPDMW+2jfDk/1ZIu/M5Y0dw6d2EgIHyPsFsS4y911I4fbUS0FQySNsU35dbSA9H42HaTvi8IakP0M0ZEcVcuAuv4hihKzMVvkZUVl6GlYrcMd6KkaYaIpjkHtKBX/m5GZqCLctman7YIRcTZcAQ5U+02q79e2+GHk6ze5BbNPr0FfMmWKFS5dELuyHGJUNGPf3do3/Fw6Kg3A7jNSIWwmlUpOJGT9r8q3Winly5xA65oTIXPpYjJgclJqM1RsFTIUE+9qjEDe9kHlUcdev6G68ZuqrVGE9aJyx63QcVfLmPcynloQZ3twdqqUEFLsdDnC+7xW5lNu5hHGdHUmMvB+LDI1gEv1fghhJlNmN9JS4TKMBsEje1ova7k7R3sg7V7yQsq/E4x6irjXBHwUfTNYDdgTj1DzMSpyuxfoEAj1Mam68JcDayX8/c5END0gBmBfP0hPv3Qk5fy0ZzRwRGmk19lZ8fkOORrNVmUotJ4B4ab9Y8bM
 pO7lA1zG
 NfnBCN2c+dfkVVRtb/Bm2dQuFYuiYnwhbH4GgaT6bVTQH3fsafquy5F82WtkGfvrJ/kQ1wdofrZZYdoW9jc5DYcTqendTivXH/p3dttJYr+ayaD/YZPICjVNYqOs+3Puv5noLFNG+jVxtjsJR9kjUyLIv8tIQBMu5vtUGMbgAsAmKcbrmukO/6ZWy/ApQbJeQSUcjiK6EP+RJo6ZV0bN9SR0WY1UnMmF47KQNDSEPYRfgSPdGjnj0NdMPTmyvT2B22dryBuVJhOlD711tG5WibDJL+kOV7gBZAOFQlWZJ74DOp5OVgFU8fOQVIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 9:49 AM, Zhao Zhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
>
> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
> ---
> Changes in v2:
> - Use the full name in From:/Signed-off-by: (Zhao Zhengzhuo).
> - Shorten the subject as suggested.
>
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


