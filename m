Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3585606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=e1AAfg2F
Received: by kanga.kvack.org (Postfix)
	id 041446B05CC; Wed, 16 Dec 2026 13:46:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F34996B05D3; Wed, 16 Dec 2026 13:46:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFB7C6B05D4; Wed, 16 Dec 2026 13:46:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C094A6B05D2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:46:20 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4BB87120A71
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:46:20 +0000 (UTC)
X-FDA: 85550726520.26.BFDBCC3
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7B40F4000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:46:18 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=e1AAfg2F;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797446778;
	b=SenNbKlfd0XrQa2a8RHHiHFofcPJFqGAyUaNZc0IzmLNSngFau03dXxR+Cb3mFy7ShMXWP
	y83zYYM3Z8s70CUj1B6CrEn1CAMkYjjublJ+/KLxvCnrM6e35DqXhIff9WuOE+ruJcHBzt
	LuKQ3cFKYpLdNREONcb9VDxd0GdDL7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797446778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
	b=uTZhtO12Tjo2FK3pt+ex6b2pvepQa29TnDJJVWatOeXNUzK27M4Qqu+hv079eEAxTGpAtW
	Z6L2ObFg9RBqqJapVoeJwoSHSs8YhIPmlZI/RVbELEIA+l7dfrDAcvcmEQQAwbue7vWQ+r
	V2QTGicDNmE0U/TLjBPi6qmWkhy+Yno=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=e1AAfg2F;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f04986986aso779592e0c.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446777; x=1798051577; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
        b=e1AAfg2FEbWDxf2Y3wLTaBePgoNR+wfaqm+WpM/hXN55IV0MWE6gN045H3OTaG104Z
         OB47PyN0FBMVugLwSql5Vu7C9Ds9iqEAbA/yQO2mNXz/PYT3CgoIqfim9ok1d36u0agN
         NqHSU/Gb0SfW8EAa6CiVdfw3DyvpRBLt35FLcNdcM2EKrmi9IKw3PDLvSyjZxI7dzTPW
         zP7DttCVXd9YFetsa4LpwD1d4v482nuCPvQFtI6OTrEsJ3C77IwNrkISaY9K8RIdPGG3
         JfAzBTToSfW4+yAC1g+5k8SMUOzEVUMNEmkwgSj277PhbmsImeG85fX4/wkIXwBbO6MA
         WQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446777; x=1798051577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jh26Zq80nXyIv1grDiWhvin4GNanZt8KGlNTZv+gk5s=;
        b=XVp3aoYvAp3jeXh1swPkp1XlAFThtcZ0TJbEafdHylvGTB9D6ki36/CyOFjV2epRPK
         zd+VkJsPEATm4x+Zq9X5ez3o8VarUCMbFOgzNWasSU/3Ljn9JiIHIeWaEoQ0gUWR1WQy
         NaCC1Z6yAr7tvgFIPn17whZtCmZ87uZscmAT+pQLH873cCLoZYHPGEaszVloRZbYHmBo
         Zw0b1szi3GxDEucUBLvBUZgCsX1MPcxcZS8rs1+YCmHcC3Jm1i+y/zt1Uu5qVyDqcKB3
         I9JDHcfWrI1YlIr2Q11CqfuQWfoXyiP6OGG4C+HOfqGdPYuPmUzY8wG+dwqMXbszF70/
         edqA==
X-Forwarded-Encrypted: i=1; AL+hErGf3RgR7ouwI+90H9KuC4kZLQL6rUsCDg4Q9+2Ih+QxWT+ANvppwK1nVRBxdkMPjrV/+I2lCoAMbA==@kvack.org
X-Gm-Message-State: AB4q+uGHxmvadMhvNYy+ruJ39v1AMy8r6QAqctmJgvZKtpcCA8+5iGJC
	pxjIhwduT70zfnxTSd7eJaEdlb0fnWH0Wtm7DGSZtNyEsYssgQKCbNXr20GL/DVNqFI=
X-Gm-Gg: AZFdTZc13l2JU2Afjxsg/WVmQbp7QG618qmWC+lJx2EE/VLft1PKn5saKlNCvtFpIFH
	VZMnRXV/Yc5Ptm3dhGvkgrQmEdhgbRKICGAZrgtXFyzlCxhv+bpzZxdrbB0YBt16CsvrUL87Ke0
	EqjIhSCHIZ6E/k8Qb3ULT7gBETeh4kEKTEr3SZc+9IyuKwtCrH7IVcdUJqStl68EYdBF/TaYloz
	s1U1kVyraJEJDQv6DRz4wUA+nzUckKdwF7447k1XD/Jhz4Gs2V2C//GU6jPKHp9jY/2Se6BQly2
	RHcMQKnqGoI/Vli/n1ktm+2VLScmw/fdn69J/HwIIWtH9Gqhbhrce6uoOQZzr2U1VxX/SiQydKn
	8RIOpG5FoKvqDfPn7sZIhNMBk/vBv4udDRQheSG76XfDxG83BBImwDemi7wZVSuTSEDOi2rKvI5
	KvyKPho/TWC1sWUM+bAYxHbzwj2h6/6xMR5o2gge2xIOH3BaE3+BcBUgFQ+Hnq3cY9pUxzzbjOk
	dUISHliO284Q+2t4AsZXSkdCCObMGciGQCD19rb0WFmHL5uj5e2OHpnQ8J2E9+IrtyjGivJ8/3f
	nikxh1n+ZuGcV1S7c+wSDyhZsQXOo3QUIzCthKACfjuVMYfVfHX5YXn92nJjgu1r3XWkfvbUq8y
	Los0IDMijD1JogKIMQOn4jH5r/vU7nK8tnSfMA3g7t8ETbLnFpfyDmFvtXg==
X-Received: by 2002:a05:6122:f92:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f1ab3cf940mr2165244e0c.3.1797446777651;
        Wed, 16 Dec 2026 10:46:17 -0800 (PST)
Received: from gourry-fedora-MZ035LLW (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358467bbsm24455406d6.39.2026.12.16.10.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:17 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:15 -0500
From: Gregory Price <gourry@gourry.net>
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Alistair Popple <apopple@nvidia.com>,
	Xin Hao <xhao@linux.alibaba.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>,
	Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>,
	Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Message-ID: <ayLcd0APkdOkOb5l@gourry-fedora-MZ035LLW>
References: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
 <179744658784.1830275.14457948888165346776.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179744658784.1830275.14457948888165346776.b4-reply@b4>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7B40F4000A
X-Rspam-User:
X-Stat-Signature: iu4f8y8rdd3f7r8ye4qhpweomwfat994
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797446778-538172
X-HE-Meta: U2FsdGVkX1/LSlrc3+DGhB3Kc4JfeUxOcagZ4ZAeYV71UDkxclXWh1IslDb9BwokUW4vGSYZHuEz9T9Z2kcVhV8XXy/IRah2EnaftjK9r7fCuqai0lQb9rogpi1HoA/G2de/XSqVXxzM49OXyXlNJz53/imU3zCqTygxpq2bP2Bd+KOKELX5yUS4pjjdG2Rc+lrTNYe87SvGrHmyMQSne+irFkZikUKSHIuH/zv7D+bwRQAcwiVCjalfqBiNtcA6OAQu93zBzKvSm8edxRF7arbh5VpcLdO3EE0iUEzBYCpOsV6m3qRMotcj7QeU6xZVVydiue/Q6ECmd902s4UJ0tZOhppD6QgCKcmCbGry+++ntI12p+vfLyoTLpulfkDv2A6LjL4ptebOtSITN7y3Jg2JedUSCvKvSgCXIgNgFrZekyzfMEJOeufullWIvenm3U7BH7OKiskylGTkkRBjZ3b+Dtmw3j4+Jc2NUQlYjI/00tKhNwXshu4AL+P0WLxRsvFktev+0yABhLhf2xDAhJZKD4B1f1diQt+cSNXMR2KgL93Rio6oMhsZpltNHrL5ziUtikvSgKONxwQ3V7INc5C5D49jv0Ec/tdif54h5uahz5uTgROBDgPNuQvOAqeVpOwHRWJiicHOLGeUkZszvbJD6Ilex6QU/mDC5AcbsTqh11Spi/5YAuU+8cZwwTPvfGn6N+kFpxcbCUaqo6lYs6xCM1rol/jye2TYCobHyzAUwgNdD47sUUlFH1vJMrb+u84iivIorgagmul7zSckFZe9FISNq1O6A9fvqHc4FZOhtlDciCGpXUY5WdCVp7DBpljAqZbNnIqUi0JGE+UTnHOA9tk5SYj+zna9WYuSJEc19keaf4qNvfQRjMbsXe9cX+C3XFP5EwiAujsoLYbiMdTk+/otaOJb4pkpIsDB30zI9+wJ9gbvteCcjjFxWL/sF1pM2i11d6KsEEUStZW
 +hWwj41l
 7LT2VUMwxsV4uM8mYRmbILf3HnZRiKGbrmvNnO4/Dj+vduN0x0/8Wb5VGJ93OqmegOTGfMaiPUCzcEt11z8lwrRRJz+T4cLomkmkL7GRI8tO3O1vPNVyWox2V/7K2B2ZbQeO9sfQnRTclpFJjtN+FuDqpGx7NEtAigKKMW/MR8ta5moSa4bh1XmZYugw/Vtj+1MJB/kZH5jiRoAY8Pb1UedmDrcXqN7FNOcj0CCLKeyBipR6M6IW4EXJfErKbn+kARBqqRhkScYaaON7hdjw0hu3kS9DS3+SL3Jbh5XhbCDnE0qYCQFPLsdwdw5joPxUexeSSwhzrbRjPrXDLjYRx1Leb7P1kBq73JUWwc+SPoE6vI+xMl0m0nggFsm5HdBPDkbC17vdKNihPPwXRkYZpnprZ2MItvqiHbcNr3O4R+tCRr/0QKOSbhb/4mwci17bLKDrivZ3ZWI76e5uh/FlSWizEwInCl/1mLzI0fvRMhk8nyaHbHB4SdBYRHetbQO91zQuIvWRY03gr03XipKOg0aYvXqGn51h2U2BGPsVslg+ZmWEMh41elArOFF4c1aDe0RjkSBf2MtIgF6bSWPWS1fgNIK/uQNivLGs6XRNX8VvacAmQglNSAvwfDJl3fwghVvZWLrw0mA/Z4thYOk8LWyJdcm68qxmf+OoYq33bbckuoyr9wxAw5eZ7Q07qca1Xd3Hh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:43:07PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-09 18:06 +0800, Zhiteng Qiu wrote:
> > With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> > across the three seeds.  With balancing off, the changes were +0.5%,
> > +1.8% and -0.8%.  The last two columns divide the system-wide increase
> > in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> > in numa_pages_migrated in /proc/vmstat over the same run.
> > 
> > Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> > Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> 
> Very nice results
> 
> Reviewed-by: Gregory Price (Meta) <gourry
> 

Well that's embarassing lol, got distracted mid-tag double checking
the cover letter numbers.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

