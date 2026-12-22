Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D19A4606A336
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 07:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZiz+byW
Received: by kanga.kvack.org (Postfix)
	id EBBD46B05B4; Tue, 22 Dec 2026 02:11:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6D586B05B5; Tue, 22 Dec 2026 02:11:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5C1C6B05B6; Tue, 22 Dec 2026 02:11:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AA6386B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:11:16 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 30C4C12158A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:11:16 +0000 (UTC)
X-FDA: 85570747752.07.4C0FB80
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6059F2000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:11:14 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SZiz+byW;
	spf=pass (imf03.hostedemail.com: domain of kazuruuni@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797923474;
	b=Z3YIeS6R+AWAmZ0Ulr5SxnUopJtkY/UQLI6cLGmOkpPs+DuEG95wImhwznK0W+GV6mkwi5
	v7zIXF3bern6iRp9PNRES//Ng/Pj4c7MKMxKs+kxeRW52nHhxxbTk4F0rhFn1NmMG0LGpP
	MMzFCdJ4OXVDsLPYs/O0wpdkijIRNXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797923474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
	b=s9erDip96TuUyAnesfIelMBkcTIt+GBVgXzsZxUa0xvcIL5LaTMee+GSw0YaTfxYRg4FLZ
	Mh49SXWB9CHCXfyCfslGmkvzIJlM/Zr0WJL8dLOJcgpKlERodwsQ35eOSIeFLsu6+87B/D
	2Nmxl/vYnzSnNOTSxKnxBmFSdXcMUAI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SZiz+byW;
	spf=pass (imf03.hostedemail.com: domain of kazuruuni@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=kazuruuni@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adaf3b69aso452806eec.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=SZiz+byWy9HOIHuS3krhU9LQM2WQKQcR0N3BclRMTnF08+3Ot2G6bKKofSz2oiI+ug
         8X3MVE3ObYVYa+q0b0xHj38NSllspq5wOEN6QgPrgALpygAtzgDfBCVQeyHFt8JLB9QF
         ln5dh65mNCCbCqpza3H+F0aPjk8+ktay2wYnz9JePqkp9K0VcEo/1jn/V11Ww7bhpyvQ
         mQuYdx3p+tOA8+qlNFaO2qoPO9/X9kyhPDNoAdvmXfOV8NkCUmGSSnpMDfikuU/VQFeL
         FIdXy4/huX8dBo2ctmbJ1xe/8rygZ6Ue4BAyXZsR89syYLv08o/YFfbygwyfNHouw7VA
         PkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=PTUmOKADCprCDRaVHvv0FoJLun22p14/+8WM3ozh9yaGvmKCE3UC7N0f4PZ+RVYMn+
         VnBlQIhVR0vn1/Gm8cWMXovjWhmJNFscKvfGvWqVUOJYArdowOhiuHRezmF3Wsyb+SL4
         FO9McHREu2sKuhUGTPTRk8t47GTF7zkTm8gc0DWuvQQy0jeNLI5IULkZaPD5tas9OZdJ
         Y8WLmn2tQG8eCJO0CYGRJXwjjpbQ0iBndTg26R97o7MScMi0UUpTH6N/poealojM1zit
         xjhSzCiAxLEE5A+vtPLHgMgS+YxLj5CbzgjfeTtX+mJ9Bg8XFW9TS4XsVX+RqdYo3Vub
         X7Dg==
X-Forwarded-Encrypted: i=1; AL+hErEIUz6FZjDOLiUl9qbT0207BjBrPurBHeZLvlMrp82nFF8+QaUukIfSvtNrIneZnci9b4/O+zdDoQ==@kvack.org
X-Gm-Message-State: AB4q+uHiwLJKZN306P6pikjdAun6SP2VGsL8W5LKpH3OgqcY6vFTZq5M
	X6TxKRpa6NNldMvw2MqaTG9plztOFt6LUh3udhtEyEv5+s4lyVsD+psE
X-Gm-Gg: AZFdTZfANvKHat5zJ70l4iqa8bmVN7qM4nzz1DEyY6PN7fjmVRhaaYrOrTWILxU3/IA
	oSVKXMeVExZPthfUBtSXr37Kj3gJk0o1ksg8MhywjECY6BtA+Z5KhV1bEMyRZVgvAgQErpzMxde
	asaFLbNL5n0hEKOECMIeDqoobkS+K82N+poawUxxun5uuIKyGlQ6HZqIRpUnjh0smjXDLkFwyYn
	kbpZ7uWl0XgAqbftlmllT34uK+XGOZg2G6kBfE3GB2Rru+wtJfMHM0HLkAhHkU95OfpO/o0EwlN
	Xm6RdewfqWQ9VfaP2RT0j+Uf7bxNqTl5cQT4aXV/Dh8nx3ROCi2fogEXlTD0xF79B29hHuZ8Xpz
	pvWriuVf2Q6ZWoQDvZF79uClpHvfarrHOQqdQVt5mSKhcynb/xN4AhraKTE8rCBPQa1FZdfEFHH
	BWe9BBHCatpU5wEb+PMm8R0nW4Z3Pt1t4s8T0oG3CAqCn0FCOE90QS4K7PPQRrMHXqGjRLUXxbB
	BHxtRBaHp0rlxLaF64VzuZHxUodTI8O6EWsZZWR6bgJbvGQnNz3NFpKWdrSC3wRYhK8S0gz2zBD
	Gvizh8LrFx6ki1VMPokRTefOEVyHM0KndROpfPwnCu/zFMtZRW8+d9/OcBDhl8BLe4+gwhqo0M/
	xmPpeSw4ZFFC8HSm6QUC48NRHC7otdv5S4ZIEzhBa0J1vdNLItoGwl3tll27DQywTpmf4YFEf
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: q59xd55au14kyxccofi5tww9hgs9yrgk
X-Rspam-User:
X-Rspamd-Queue-Id: 6059F2000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797923474-98697
X-HE-Meta: U2FsdGVkX1+6NXwinKYiaChCwoQ2A8DTt8Qlmu6eSWIasB7hU9eIpSK4afkuEEsljz/cMpUM8zxeYCj8Ul7aPZNvTS6i9htZeoP8PD+BAlT3h14geBfTmrvhIj7XyrczmFC8unsBndnFZGs9ImUU6HPj2b56AEO6c5gyXxVKSFs4/Kw7u2Xhxv0x5LH14AUayThfOJbbGErAXYoVjNbnbq5lqeMsJXpJwuNeb/B6qea78pj84zzCBSFyXjWHqAFZ7he8DnotiqMtduv4g3S4xKoVD++Avr7DtduDJwnu9m3Z3r/qB1zfxVIBOyqGBbPmT+BiiBdUuK3Z7duArb/5EskRn2KDsoMXeXstrAcs5YWxer8ESOX6r1CGx54xjJqzom95Yxnf9/LSRPTH2dVFCXs8wEUPsvPe7GxukGiDW2oQ1paX6u7GrdIJ2JOARDIE3KACiQHSftvxXAQfK52NQxoCopstZx7YVwnHDLlXtkzVii6azpClvpVwMpOdv5iRMef7oDIOCV20JCdL6VNzVrTu92oy7Xp9FWIj0SCMEtX50nqdadhFKHRF0DbN3e/Mblnu5g3KJNOGiVfmGoATM9g8JfUMKGHvp1bC6+6N1e7RSxUNQ6z0rWdkkC1CKf7+6clQ8K+bUjyNLEImHNPnioXoIecm8VnCMZhKApFNdRA0WFa8vV6wsSsGnI85yQVMjRIHt2dqI+SiTBtprJtt8XJse9mSRf9d0EkBFynJi2R8h+LcOpGzKIaoArSDYrhMssu7kfLVL6Ihyklw+xxVZV7jIJoszzovq/1MqxFCewSRhkEFBX4IUXPVdXzausDaQN/uZTF1MoWtaYPCghpEeaiUUbagVuJMM4OWP9agmoNspPDwNCiJGDUwJLRrgWeXFTMnxlIov0kU09YO228c10Z5g6ywqzvhHZ8d+HzvCd93Afd3hShmLqELXAwmtHTfeFlqsqk1dLsSe59s+83
 ukk2ORZC
 EE/1VXqrMy/Wl7w2x6jy8hAFWchpo/dsOUv9UqrxbeXXf8M4t/nnwJUQizLTPKHWxYEUnODvULE/p3vOISDSmEQ83UBQoorZrMZCCwuAfnD1NtzZ/9jvvpl9hLFsbBQHPboy6NwEASw/UOHdWbkO2KUu8JH6JbUEk+TEUNmy147DnIWz/xiKFq8rJc0oiRY0d+3iixbjOvnMyUmPYR20Qzd1HxnD2m6Fwa00KG2Y7z7OyeMWrt+2DEZxCigAsiquhq4DkL/JkLGXLlqe2YRg3cq3BW3CSreQI9/UBmCV+CSV3JZyjLFZ2oXwaLXDEkeRYF7V8jzX7oIfAu0stChfSbPUkyau3//oEoFeoHarsCUe6nmS9mbL9vfTfBMNLJkUAEVv9zXKToivOmufK3kBHTNPNhgDc/VkX9RcJs53DWy56uAFZBZB3qIG5A350oITAQTJfAstd2HrzH9sj0E/kBRR6PsgbtZlUkseiTe8Y/pkjdNUuOBagRwDtZy2yFNdakJq10ypO8FnHcM158vYnO+HQCrSA8THtqGCAte0V2+3z4MhsANWnE9W2dipHLUBOgGYP5dFVsuD8Oeia3GQVnxCyrkqEyy0sEmN7ajbwK3SxNCFz2WJXNUOIpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke

