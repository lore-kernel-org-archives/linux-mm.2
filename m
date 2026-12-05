Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F560606A32C
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=q1uLcDLa
Received: by kanga.kvack.org (Postfix)
	id 368B66B05B2; Fri,  4 Dec 2026 20:24:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33F026B05B3; Fri,  4 Dec 2026 20:24:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 254836B05B4; Fri,  4 Dec 2026 20:24:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 060BB6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:24:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8C8571606AE
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:24:44 +0000 (UTC)
X-FDA: 85508184888.10.FEED66F
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf22.hostedemail.com (Postfix) with ESMTP id E164FC0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:24:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=q1uLcDLa;
	spf=pass (imf22.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433883;
	b=7iGv7eH0LLGAn6WE0KIY1YG3ugOGMiWBTFhOn3JV+omPNgQ2TR3LINq19Aer8q0hYvb38I
	TxHwZWaxbINaB7qQ0HrWhzswEqo9oeQLZFon7sZmUTXSBSr1qqlyKCdgey66RBxQvqNjF0
	hCH22N3gMH1/FJxZdDchmb7N2xlrvQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=GVrmeXctsQrwEe6Q1IJhsV5SLqUOaaOqZTto1CFyO8mCoKQzNmyXoX70mR3V/Y2t5Y32Bs
	C5BzxOslHxkm6mZq3DrPe7Kd2WAyB00p+mC6vhORXhejl2WuSVu6+/Xa2T4ciGVj/IIFlF
	U3LA0evUpW9iOFv9Hqb3mHuIrnCVi54=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=q1uLcDLa;
	spf=pass (imf22.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433876; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=q1uLcDLac4Ox0pvcSB1yQXAbBbSZB2xeYJfNy6Koan+DjrYGh6htXWIaDbp4K/xqCwg+GcAGVB+ra3Tfc5vv6A62+3BwHu/8M7iDdWUh2Rc1Xpsn0cqSPVBfqM4n/CEI+q55NovjN/NgZ62NOqwTmSnvq4BFX+zHm/shyq1nhI4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGIK4sG_1796433861;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGIK4sG_1796433861 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:33 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tongweilin@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org,
	mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v3] mm/highmem: refuse to copy hwpoisoned folios in the !copy_mc fallbacks
Date: Sat,  5 Dec 2026 09:24:19 +0800
Message-ID: <20261205012419.1406200-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
References: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E164FC0009
X-Rspam-User:
X-Stat-Signature: f5x6cjfkxyfhfncn5ujjkkxryd7znh76
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796433879-298265
X-HE-Meta: U2FsdGVkX1+9xmKUIqM37t1/QVtY+Fvx6C0WakW4/70dUBguFfYv0odBctRUaaV5zBhgv6dCY4UM0YLuhYpxxSjCF6hyVMojzqmYg2mUUJPnBXSljaKIKrOWaoErNiutB+Osed0vubQIlMU5I3tjvBbFiB0BF3dpZDzn3ENOhT5RSL6/eqaczx0Iv2vFTIMyuDeZpXALsUUFAgRoO+Qp1eIRtjxAt17aUxbYT1f2rdIWTaO8EYwthRd5GIXtd2+0abJ+evBG3FjLJitGqatGgk1eEgxP7PUkLQreRgeXNWgH75MskrqKGoMD6CGC7Uw/YVcStdaOzJcmVpE4HliGLP6vCtTz2SMrE3WrZLgPx1X4FNqoI4UP3ubndGFml1r7CeXupMk0O12EWvakhRcTp3Qby6QHPkm4B5zEmujkAhdH8e+OFvaqOXCzrCd6ASQOwvun5F/tERKImJXgxo+7Q6n7Rvn/FJCgRRV17F61IbKzyZML88OXYbmb/a7u1KJhTuOTygn9EOiH+GQ03BO75zlUIkp58wM3xxkwayefsgT+OkxNwNla1n+QyihxPhy8nsFUEd6rrlaOpcj3bRkdS8TJAwm39TGAd3TaEPPzSlg0dr01B3KahwEwpM+GMf9NH8DrUFKoM8D2B1ku+YYDvisw1XElWiu2bue0n/3ZA2kSCekZchxvSRWQ546NxzIFm02e9jNPdc+1ZQYengPh28qsaYdhtUj1jDtmbr0fMfYInbM4vKNZDV4d56BcOmsY2rJgkwcctK3uQTPXnoRldmINHpt0I4U63yLtN3PIbHmQcrqMXlpoEpP/xGphGNyAb0OohriS+EUyxso3ejx2dAVUuwhqCtoox3pW0hivYs+UVaiVcG2IJCdttvkHleN/2cE0x7X1FTG1NBw1D8UsQNzHzaQjZOwfWDmt4TeEUhqecgiG/JTNUnDAzLF3gS0FsHs5yI6yD7j7hin0fAV
 BotPJO+D
 0eaXkQzpcbcI0Rap6uixSsXqnhZhYDxAmfi/uqF/QXnp4lQ39t+yjmdbs3NdyZjxP6tot000KUe0Zx62nyNZSewOW6+gmTTCnSqsuOUT+TOwOBX3hJh2jKHmrPbf8tJKmRiczo5aoid/cmnzgnVp6OMPHBZznT0lFEjSYkZDAiMXe5tBr3eRmlyczYbx7kaHpuRE5G95BaxEJpyOiqvcCpaiMiLkvepe7Z/KEMFug0XYSydW5h4zPvLvYJvHRwEKkegRMmH08XmsFn9YYkq/CpXndCXUvyAdxwVPwZTNBZiXA3KIXEIBGsVMFYMPO0Jq1brcCqd+oEX7En+eYXl+eAZmF/1S2+XhkLzHC2gjO56FcN42NO5Bqb4LNSCAuS3IqWfQgEV6HHyt9avxdRB/WitQQZW9QjghnL+SSocLNSpc//R8rdceJcfWwWDACBRKaqLIQRkzFCcHxdrtnvKWYLTd/NE4oFtBDp1pc3cohJqYOf0sHEx2t27gxvSLiidK78BR5KzqhVU1EgmuZTw5oRExfc1j9sqaiQ/1MXrFY9HfR/CNifebo0+OBBy7wwBNkvYJhEs/cc8jHIiiOsZnumg8HCeUh6mPJEhk7e0Ok4TGYTXA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Weilin, all,

On Wed, 11 Nov 2026, Weilin Tong wrote:
> I will be taking over the development and upstreaming of the arm64
> ARCH_HAS_COPY_MC series, building on Tiangen's and Ruidong's work.
>
> This work is already underway. I will follow up on the feedback
> from previous revisions and plan to submit an updated series
> in the near future.

Thank you, Weilin, for agreeing to this handoff. I also thank Tiangen and
Ruidong for the earlier work. I have prepared the next version locally.

It starts from Ruidong's v15:

  https://lore.kernel.org/all/20260618092124.3901230-1-tianruidong@linux.alibaba.com/

The target is upstream v7.4-rc5. The new version addresses the outstanding
caller audit, GHES context/queue handling, MOPS/MTE and poison queue/offline
feedback. The cover letter links the prior versions and review history,
documents the changes, and distinguishes completed validation from work
that remains untested. Original authorship and existing review tags whose
conditions still hold are preserved; substantial rewrites require fresh
review.

Adi's non-APEI proposal remains explicitly outside this version's scope:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

I have also raised an interaction with Shivank's batch-copy series. The
proposal is to separate raw-range batching from ARCH_HAS_COPY_MC through
an explicit architecture opt-in, without importing the batch series into
this arm64 version:

  https://lore.kernel.org/all/20261204034522.302814-1-jiangtianfeng@linux.alibaba.com/

Best regards,
Jiangtian

