Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27C58606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=D0OLLXSb
Received: by kanga.kvack.org (Postfix)
	id EC04A6B00EF; Fri,  4 Dec 2026 17:05:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E98AD6B05B5; Fri,  4 Dec 2026 17:05:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAE386B05B6; Fri,  4 Dec 2026 17:05:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BB3DF6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:05:36 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5A5181205FC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:05:36 +0000 (UTC)
X-FDA: 85507683072.24.EB4C85E
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3C03F2000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:05:34 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=D0OLLXSb;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796421934;
	b=haN+z+NoBgt6Wx1H6KeL9EO5Lk6VPSUX/2062YyGU1JhbvCxQ4yV6lwUesP2eeSemNfFSG
	KjgljXNqOFbd16FI6ImTT6h2ZbvREr4uLoIeUQ5AEodpPIXnG5psVx+imdjdj9GInq7eyR
	Nr0TU0ds3ADGwtACPGoGpfC+G8IN6Cs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796421934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iRopk0C9lZaFzdYDQJSfJD6Pm0sDOcbKGs3fqRRrxak=;
	b=ScV0AGH4ZPPGlmaJP3HrhHleuxcxJe9x1CD7fIf73JfqBDk15Uybsq1GFZFmolV49Swxni
	78FOlabjxxzzkZhsSkcxLWP65CdJBvlvuILscPLSRTMZfB8Zll3RMdBWsXLy/8nTg7OiYV
	Zzr7vOr1gIRei/5XIVvhF6RnS0sMudk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=D0OLLXSb;
	spf=pass (imf03.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 7A00A40E024D;
	Fri,  4 Dec 2026 22:05:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id TWfULsHggEAd; Fri,  4 Dec 2026 22:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796421927; bh=iRopk0C9lZaFzdYDQJSfJD6Pm0sDOcbKGs3fqRRrxak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=D0OLLXSb54K62f5uc1MW/O1vr5itsCPOnVDgXVkMhZfVZLz+i0NqEEGnPX5m/GU/0
	 OYeQI9oYU+9KzA+f1qJyxcMGcGX+HtxlAG3U5GEa7qDAJA4F8XxmhSd0VAhESFQDYi
	 LY60p2sKrAKubg+YggHVuM+55bJJwyDQCVy9xPnB2zGEJQQxzbzfcVwnr/0EEby+g3
	 dZHzXwDriW5hWSd4CSA+PdQbf/AXGWiyQTfh0QUBhYhbRQuAqIBeHQTGJWnbEsLKUn
	 DQPVpYF9/tm1iebWOf34RkM05zhqF+VZf4fIqpqlendCFdvZcbc02hRIKLXFDBe2qK
	 5JAylQY0i+/09Dnt4ikV/kstaevcni5/s5jP1YVLloQA2Zo7YsELJxu0Xnw2CLv637
	 wwksxvT8b8WwJsXuMTqpbCYj93ao/zsH2kpQSHcFIy10UJa+QJwC3hA2UzBJNa0iO0
	 hr0CGiS2iAMMSU3zhRUPuoMGLzyILUO5M9Al6jT2x/7OXAhveNwdQglRgGeoVjmm3a
	 OI694A28IPgAurLRVp9FeT2VK7lO7MEmO9PUHV+PVu+3YpvyQ9I1tYheOpyqflZh9O
	 h9Ig5wCfF82IOwoL/I6dmjjjg9NQRt7dg7z54Ge2FNW06pGeWmAuMd5GeQNUJj6/Vo
	 OmVHdmenrogL5zuVpthTA83Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4C4BD40E0219;
	Fri,  4 Dec 2026 22:04:50 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:04:46 -0800
From: Borislav Petkov <bp@alien8.de>
To: Shiju Jose <shijujose2008@gmail.com>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
X-Stat-Signature: wgdnmny68wibsjjwff6tcce1pc5o1qgt
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3C03F2000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796421934-845282
X-HE-Meta: U2FsdGVkX18PAp8iusNdeXXeTC2ijHGAxPx+OvcpZge+UOAxiFuo+CcTcLWeInnvjPsu0ygLRjI2fOnHCkmlB9EVLJKWsREKs+IWrqJIaFQWM2L46sMFQhPlbgveBmgwA+Or2OYXoBSgUC6Budrjl1aUaOBCI2gD621iiatOygZInWcJm3DuCgFdXDSFn/qDfeXz8tBJM3T4x9tqxUX54L+JS2/FJQHQ17B/iknl1nLE7DOvy0IAy2g28YZydwCtjJRye2ANWZGr6bVWSDnIiI/IjXV5isrL4oQqt56nLRiX9s9MHh5fPZLyvIODWi+H8kPLjln/A5tWrGEfpXyczNVNHNfalSdO4+zA3iFcRj3lCQ08kwHZINPVC/z0Ch1wDsWDvfetnuNyTHkvgHRLGmuEZWfv2Y7uKv966aZIRGwDEPcs3iA783oAwz5TpBuvdbpJozcgyCHCb9faujqwUU+n9EB6f9EL8pRd5jApJHeW0Y5ooV1InxpPGbm0ZIpPHSOBFor+BQ3nbHVOHr9wnBHit6XlUNqEwhnAxz/Mk8YW7T3yIqKZ+Y6H9u1nHgrTIx6z1Bs3vXs6GwvkPbUGFHeX5vzTH7nvwTffm+3Swts4QeGXeusZ2/FkI++ACaXxrjG7DGHZjBP6GqVWHePAYb/QCM9gp3C30tYJ4HnXvny3rUt27MacpCke+/gK1QUSVED3XXM4UNaSNCTKrjks0JQOWW1njISOGc7ipkNKJA4kPPqYbO2eXS8277INbim3fbjSzxpbCwghv1eJXpPMnhXXSdm8rGCQtylJ2aXTUm5MkWj7z9/Zl2IcnNRw40qOcuouvFjtbquZ/ZHPeBIM8LsIDBfVoi6m+7onbZKvaONafTK7wUHFL4LXaenAKVaI2WKV5JOsJmnRIIQysPwOuKmy1ELma/dSSOAGrZz0oSwDwbS980TcxsaiMS5W9/WKkmwKmFZkep0d2Dd4A8e
 giMeBwnm
 Areocf8fD4nyayR/DDh29/nA6jivpcNtsyHCX/f/d5iL2n67CVsaIwSjscbO/aOXgxu4s32qT/SeLAOPl07GrffUW/xdYU+d7n/NuOnApyYBDzKuO+Bl+ZIQDoq3aDNBJbeA844UFfhwsaKiNyMp5HOkTaavRyXVi+hOLvKjLFkVKmGLNsUDXWNmsemnxo2Lr7JzCp5JWrECSXhIgK27MsB6yu7m/dEJq3b+02IB1gq2ftsLVGgLTUeuqZJjBGaHJ0aDMdLZbjb56P4mRrvRT/kUil4wHA+kEHxa7cattRN2UzHkRVpPAvsprPV9gwRdDWoEAfGm1v9/gmRpr6pB30l3RpntutHd76J9B6uiehp7+55HeeaTj7KndcTAPjXeE9t3Br6RvMYg4i0i2yUxT29nspYaKTWaY74OwvemojBtx6LbhuHrKtY9Rjn6Buhl5nbx38PKk2vLWfwT4OK+Xc0G19im1IcFaViMhPVvw/3G/UunsIjaaV5dPbC7AhWnqxD8MPm8JkujpCOk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:07AM +0000, Shiju Jose wrote:
> > Why is it so important to restart background scrub when demand scrub is over?
> The restart background scrub was added log time ago based on the
> feedback/requirement from the
> Jonathan/community.

That doesn't answer my question.

> > What is that unnecessarily complicated synchronization even needed for here?

> These synchronizations were added in the kthread scrub monitor function to
> fix the corner cases reported by the AI based code review in the previous
> versions, especially during/after simultaneous cleanup in the
> ras2_mem_drv_remove().

Sounds overengineered and not really necessary. Lemme take a stab at
simplifying it.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

