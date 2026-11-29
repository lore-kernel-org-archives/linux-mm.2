Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 635C9606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4Uy2Org
Received: by kanga.kvack.org (Postfix)
	id 28EBC6B05B0; Sat, 28 Nov 2026 21:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 240536B05B1; Sat, 28 Nov 2026 21:19:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 155996B05B2; Sat, 28 Nov 2026 21:19:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E1F086B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:19:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 826AB1C3AF9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:19:22 +0000 (UTC)
X-FDA: 85486549764.03.71E9E6F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id E6C6140009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:19:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F4Uy2Org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795918761;
	b=4CCiCPt+AB20iXebYabU8RVdBGA4WbeXRaTrKFXE2b4jPefAGj8aVezz6ZhaNQL1r+EmXP
	CmIe9UvZhSPSfZa0N9n+RhFaTWr9boSYN2qsMBLmiJQKu828RlZjW0hS8YslEWK9//EMW+
	qr9BplEyUUigWvFqf7SrKh+TVmpHS80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795918761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IQg11T/rhRAjZYOroylhjMNjz0ayJnin8GYDmR3VASs=;
	b=NXraXInBC5awwVy21RzffcOP1cHYEHF1y/v7PgtlYkiQf/XhoIaOkqkCAGD0K7QhtvjCMr
	NBuDUzHYVp1CgAumFtUpVggTbYsTnapi9NTnZNZAwAlHJV+RJVB3zavKva0GoM3L8phIcq
	rsvNufhDCLc1N5qo5dlNhAT7hEdoaE8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F4Uy2Org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC50F415B3;
	Sun, 29 Nov 2026 02:19:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CCBA1F000C1;
	Sun, 29 Nov 2026 02:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918759;
	bh=IQg11T/rhRAjZYOroylhjMNjz0ayJnin8GYDmR3VASs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4Uy2OrgRVseZR7k1sPoERHhM02KJn5P0LnfgBKFXJx2pJ698huwe4WbUg5G6AGDx
	 mhTWot5tUR2InSEx9QXntru83tQXUkidWBWmkiJM4Rl5PlttBva3vys22p8QXDvjw2
	 SDi9Q16V/zHwY5Yon9KCliU24mLYTqNtLyc45CjPUO35pR43bJelBURfsQwh9sTNft
	 CvBy86AJtmOPh+fDqCdiB3jWLdg9PzopsGSG3lXrTJHK8q9qU2m4B5wHmsTerjciKu
	 kXQ5HiV07KpwYyy+h+9qMk+F2+509I2juNuJxURHzuqfk6wtjtaX9Ys+7I1kgrdgIg
	 J1nzoLOO3HwKg==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: Re: [RFC PATCH v2 1/4] mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sat, 28 Nov 2026 18:19:11 -0800
Message-ID: <20261129021912.158977-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <91ff543c-613a-4416-9f34-c9efbfc40bd0@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E6C6140009
X-Stat-Signature: p8yg1tqo1barpco6aogac1wd7mrqkjbz
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795918760-48197
X-HE-Meta: U2FsdGVkX1/xDffr+JZKHvaCIEJv59YD8IdsCfNBzEYneD0Ny8BjZgZ2V8UbMcnotgm/G50ANo/zKeI8TYcNnhJgiSKmeIKbJhOLFmm13/Q3JVNTl5c4Dj0PEz11q3J59CRA7g/gBhl3+AY4osf8vu/AymJBoxaCR/mLQrmFNkV9eViATAy1oNT4STxufd07SDwPYbAE+VLwqJ5ZkLJFgDCuw1lB+TnZQ4yfYc0N6+Q5DyI4OZlxRtdB9XHnU0+YD9Znw99Zt5vYdILifdZ90wlKqOXFWwQQQ5VR+BVfDN/AY2rW9qZeOuGvTKnBNGdvz7Tcepth8+IFhIQ9HsFz1WigCsLXTSZIgbufQmVnLW9sl/s+WVMZ473hGWKAwjJ0SN0ZwQhi1R301XLS5r4lZJcALeJbJ4ktRQf3LZhInjnOARVlIAXwBg3t4E+fFynrXIPYgVznZWgJDy+SISvbkBYPF5XX4WzoD3pU5OEE3imqjeDAJNusIe0AIdod3GM8rmwQvFHwUIvsKDiDcZVewlQRHTTXUVBu+PdE/jc0DLQQTy/dSHVZoCi4M19n/KUDJjSsZCkQDHXt1vsj4D9Hl+i1DLzMIhN7XG1mYGnR3x79+K4Z5WmWEhW3PyT9axy+XPWZYST686TQxtJlf8ZOREaAmv1GKSoD1e/+zI5/x86Z2lRFaYzTJlLOROmU6gybgdwFTi7BDEcXnJTCiqWE5ZAOP73SXkdKdcsGVa+d0d9trM/ap7qZLc9jdiMkNxScLu5JEEZHUmHAr3WpRF/OWCZordStz8ey4rQxYto3ErIKDOVOdP6AGWAGoRg+Ddt5fS9ADkgCpve5PHTDyX/VPZkEqicwrbHSz8+nocBHWNpZjIJ4WPP/JhSgO6xc+yla7/PmEcz6gRfz1znkvSXlOex/BwIJQx6fu05P/tI8i3EHY71s2oP0zr99JSiGG/cgbj34M2xEswNxIWtwZ0F
 7FFwg0rZ
 7L2r796N5cLIJ+fCkar8+Fm58GH761QjqVpD1CNAz5EoU883OZ1tdu2u9H24yIXcEnFnkDUy+14jknBxtPTiZQMIJNcH8kJ5R3zRSBtmz11vIy+aOjS58o+asXcji/lRpKL2RxtanWH/p82DB3hubdtNyqkgcL5a+mlY/HK60jLsEBdFqJOJNkGe2CycFCC8Zj3chfcHCY/pUt3yRE0JCf4vGPTqMOXv5lbt3YdcmOryAUOAjVKmJnJhU2Nxg2+RHKq5m50fvlPTMI0f7vAponJVlwGZku0qL/AZKfBY5kFCeHDxZiNUxaVKmLvQpJeaPBn9N93IRe3tixziya1xDB80uZlcoCA8qosq8A95fL2oXQ5sEfdwwYOqPD3cMMwG+WnqPMKN9dBgtmJLo31peal4WZIUaH7fDMLr80GCmxLn3EglceyXiISzeGWSe6J9uF8pCvy1yS3SO1LVRUSCKwbehr+YNylW8Dc+iqxe5sLm95VpJPF7Mfkqb2EDIdcKJnQfPw9JYrdokpIlcbW+7yfgWOILUxky3Lc040QXKag43T87t4H6bnMzufYhIhXl/pBSpHJFhQ/nOo5z+BUyOfNHhW5fYuD1hP8n0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 08:51:17 +0800 Enze Li <enze.li@linux.dev> wrote:

> On 2026/11/29 06:29, SJ Park wrote:
> > Define a new struct for kdamond state file user input handling.  The
> > struct explains what user inputs are for what kdamond commands  Define
>                                                         ^^^^^^^^^^^^^^^^^
> 
> Missing period between sentences here.

Nice catch!  I will fix this in the next revision.

> 
> > an array of the structs for all existing inputs.
> > 
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> LGTM, thank you.
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you for your reviews, Enze!


Thanks,
SJ

[...]

