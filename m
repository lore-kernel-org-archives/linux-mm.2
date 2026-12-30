Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CE12606A697
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:13:46 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 56A736B05B0; Wed, 30 Dec 2026 03:13:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51B166B05B1; Wed, 30 Dec 2026 03:13:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40B1D6B05B2; Wed, 30 Dec 2026 03:13:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 129646B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:13:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 69565160AA3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:13:44 +0000 (UTC)
X-FDA: 85599935568.15.ED27B2F
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by imf18.hostedemail.com (Postfix) with ESMTP id E09981C000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:13:40 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of zhaozhou@loongson.cn designates 114.242.206.163 as permitted sender) smtp.mailfrom=zhaozhou@loongson.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798618422;
	b=SwGIAjEvwUjCcxPZqyWX+ZtLa9PzjG1i6qepDwVEzZ21/kxnAh+Cgzs490xiPDi2kRoJJU
	w+pt9u+jv15yavmLdLZ0tpCw3WLWoNq8t57KY9OD/ysG9WP/lc9jgZhd2quPR0vzG/MBYd
	BI3JBR23drTB9iEdg/a/EQXStpyD5HM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798618422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jI8EFIjSHpnmYoLYn5RzW693WMhaB/4R94h1rgKFQ/4=;
	b=ozoDvQMfqt07qk9z5RBUp1JeZFA73xRZ4YT5MFtAYb/ZwNbbeRjEmO1n9BvI19CAJBthWS
	TPNMCNL3BHcoeEYq8YrbI5K1EMenqQwG0XHV4rCxGqv+48v7b/Xfywbmhknal3lE7f55Bk
	guz9sZ+tBGxZtqLQwCkgsiJp4DyW6ZA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=none;
	spf=pass (imf18.hostedemail.com: domain of zhaozhou@loongson.cn designates 114.242.206.163 as permitted sender) smtp.mailfrom=zhaozhou@loongson.cn;
	dmarc=none
Received: from loongson.cn (unknown [10.10.130.252])
	by gateway (Coremail) with SMTP id _____8BxLNIovTRrDn4tAA--.55993S3;
	Wed, 30 Dec 2026 16:13:28 +0800 (CST)
Received: from slurm-master.loongson.cn (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCx4OAmvTRrTbkAAA--.1677S2;
	Wed, 30 Dec 2026 16:13:26 +0800 (CST)
From: zhaozhou <zhaozhou@loongson.cn>
To: akpm@linux-foundation.org
Cc: binutils@sourceware.org,
	xuchenghua@loongson.cn,
	liuzhensong@loongson.cn,
	lkp@intel.com,
	hca@linux.ibm.com,
	oe-kbuild-all@lists.linux.dev,
	david@kernel.org,
	linux-mm@kvack.org,
	mm-commits@vger.kernel.org,
	rppt@kernel.org,
	mengqinggang@loongson.cn,
	xry111@aosc.io,
	zhaozhou@loongson.cn
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> hung_task_init (section: .init.text)
Date: Wed, 30 Dec 2026 16:13:18 +0800
Message-Id: <20261230081318.33173-1-zhaozhou@loongson.cn>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
References: <20261215194853.JJ9WajCp-lkp@intel.com> <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCx4OAmvTRrTbkAAA--.1677S2
X-CM-SenderInfo: p2kd06hkrxqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUkFb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6x
	ACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=
X-Rspamd-Queue-Id: E09981C000C
X-Stat-Signature: dsntk1ouknkdohp4zbig7iqyuh9jus49
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798618420-733389
X-HE-Meta: U2FsdGVkX19U2HVQQl9Ycug8izgJtno84Xe5dHAgRD/yWI4tX1Gg2cmL/OEqLfAVq2Mrq5PO7opGW/lCFRT65vEEdFw07JfnaWUNA7bFOC9/LaRFdNk0WW5pDa9Y+TyDK4MCl4zMLHqYYTzfBN0m8+62HVpslFFjEf6oDgrfvUoRvD+CHI1f9dVsQBJm3Cxis0mgF3tOdONLdmTwxRAMBlaXhCnTkL2TisFf5TrqlqG1JoOnpMH+rza/BQP5Pxfrm5keMdWDSBbExLaI2eUQ1cEusaEQAk6oAmIxNiiGey3r1qfaW4OFMcpZ2gzTGnV7IYgo22BwATkFsoep5OzXxWSoTuHBoTV972lvDGDZPu6kZaxRexGwFuZAyYhURmXNze0K8v/lGz2VvWcz+GVqAQnI2BIwaZRVckMUnq/Q07qF+GghIhVFXsusIJ3zGiuFUXmZxEw3NKG4UBzEblIoIfkfRMIZPb9nicChs8WK2NWgFKrevajRAB6N5WAbnQLxJ7nIvIHKbaYgaS1YFCwql9hx39OSmytm6ulvcvhatGIOEOXH1Pk624tTd215kWUuIVhE8wIV5iKereyfQ+Ysj0+9lnKacS/B9XnhNsPfn3U4lPGArGLktMN049p1mXB+chmu5v4ItcFtePhyTP0M5k1MzxICkiSsq17hLBzn0HAe0wAaB10jsZxM4WaSWCF3znVBLRVhYA1wW15HK/3nvChNg4ToaV2pcrzak5RU45ScypZ5TpFzIcIDQi4F6crKczkQvNQa8i2ABC+DNdR3/BxTAEoksUKNhjDEngwVSl5EeRP/IL6Jit2vFAUwwp3iv+hGH9tlesk+mCPXIkl32JjffgVAOFJO685tXjJNHKJn0jx5zEstX5AmhjQth+uhK82jyT1LElONuptsMDSLqCpijjy85Se2kZFOTRmSogqRoFt478f4n4t31x/qJ391F4U5ogCzp9o4KB60yBg
 xbGOE4Sa
 F+Ymylmill5+J+tUHhMPHqGmFObGL5bk8B10zS3XppNZ+TZxz7hSHZS1r13veUF5kf5wUxkrQ52vCl0n61dTyW8uzRQ5LR2TzCHoxn089tKfv81zVMQKwgN7/uQj2CRfTQraiVCi/IqzJ8bDyecJdL8HvWkNb+DWvjSIHu4f0vd32r9bz9YFgTI6tMDxKSOFTEkEy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 17:54:13 -0800, Andrew Morton wrote:
> LoongArch GAS keeps a local symbol for each referenced DWARF string.

Hi Andrew,

Thanks for the report. I posted a patch to the binutils list to reduce
the number of local symbols that LoongArch GAS retains:

  https://sourceware.org/pipermail/binutils/2026-December/153622.html

I reworked your original patch and extended it to cover eligible
relocations against local symbols in other non-code sections in
addition to .debug_str.

Do you have any feedback or suggestions on this? I look forward to
your reply.

Thanks,
zhaozhou


