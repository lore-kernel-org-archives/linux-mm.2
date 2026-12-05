Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20D3B606A32C
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D2wOS6Qj
Received: by kanga.kvack.org (Postfix)
	id 0A8176B00EF; Fri,  4 Dec 2026 20:24:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 07F926B05B1; Fri,  4 Dec 2026 20:24:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED8276B05B2; Fri,  4 Dec 2026 20:24:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 78ADC6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:24:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E237A140622
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:24:17 +0000 (UTC)
X-FDA: 85508183754.25.418FE18
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	by imf08.hostedemail.com (Postfix) with ESMTP id 8AC9516000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:24:14 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=D2wOS6Qj;
	spf=pass (imf08.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796433856;
	b=7EizPdv3cUcFDphvYgNQfJnbtVTpMIdQMVMQLyEOxnjb42ULZ98WtQKRpe+NLziOOFZqDd
	cej5fh1xufd1cteP8DORZRAhuBXXrYB/2EyqOpA/614Y+u2XtJzqLCOq+M3wjRx7UFr/Rr
	dfS7Dvx7KZ3d0RDcZxNb8GmeBKoSOWk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796433856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=x6MaHSa8UfVCavEeVV1knpAe14c0GV+BTQKccH1sr4uaJGHbuQqxAvFre4CFVcNCiggPzV
	eEOdIfiOgDXIPPJsh2UThGRWJyxXkpfh1kjmpqRFiSXfePK8UH8FH8tba5tk+oP9YCACCV
	nNvv1B6tZqi2dQaS1dxtenV7WnQbWPM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=D2wOS6Qj;
	spf=pass (imf08.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.119 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433851; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WLC6+GNwWQFh0cEeAAMCSOHz9bvXhiCDfphYp42yVmw=;
	b=D2wOS6QjVfp0/rEO34q4kSAb4l2ao7ztvSVYqgKCXpg5Ja9btsLyg3OoHsi8sAznFQGsQ1YTjE8Rq5co3y1bIv7rVRISohW+oYAfmMDs/MYKKzhwhQ65+Ozosp+8uTSOtxfoJKXXSs/JW6IEGhnpldk/AsyTF9ePd4Gx+J26lsM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGIK4hI_1796433838;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGIK4hI_1796433838 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:24:09 +0800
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
Date: Sat,  5 Dec 2026 09:23:55 +0800
Message-ID: <20261205012355.1405976-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
References: <20261111111033.627610-1-tongweilin@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8AC9516000A
X-Rspamd-Server: rspam03
X-Stat-Signature: f5x6cjfkxyfhfncn5ujjkkxryd7znh76
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796433854-195283
X-HE-Meta: U2FsdGVkX18jmnV7brTjr88aR7cpRIAaWHVAn5bEWLfhNLBgmjo0o1Fs6j3bFPSGZT2gCU9arwYIcOMseBSAv+rbEYpeddIiPBt2A27vs4YPr4D8Z7XmZbmFWHUwx4uDtf9KWIufax3SY945FamtW6zl6YHAkneFyhfaZP+ruKxBjhv8nvDzzM8ajy07zISntNxV0UEdQEZn5NRSEWmr8ulKAFCCdfZ8ULwyI2Ku0RfLnoUalNy2IB+FJM1AyKaokVrv88RlqeNbIpDHM0uY5e9szFNMEaeNScb6KX4kL7PWiAHdYat4u1I0fw8hnGy9R9N0j8HExkG3WZXasknLB/xlgSH/IgQiElhwIOcf2hUn78WmdVXj7DtplH5Sjb7zslIcqly/AfhR4ygcRFnx6VuBHeFfxAU6oYoihnjYPqEmwgTLHYbVuAhAlMe0pkdKqURrG9VHN6nIr1NnvNq6KxtpeIEwVu1+hMlAPSLfOQ7Qs/32FHJTMRtMSfSNKlqxkGAj6FEG0qmo14gpNM4e6T4E7k+Gw8CjTRv+LvOJtHUsPfeizOZ7dHoiRA2HnPe7jk5wQ4Bo7PyrSBrSQdzgqRzUBJ8hfZsVZf9lqUklJROSfhDnLim+5MbotImriSNQOdcdCxnfdgbI7/3tGvo0wu3levI83a4J7e2Cediq6Imm2WICcFEX9PzQYN4E448DDOXlFZDiUMu9e7EdRG2HTO33Pkm8ikypIZV8tVv+V7h/7v/fulIM09EUmnvE6fPmEHHGuFQY1seFEWGGPWgamoFwYnv4UHpDv2sr89LZmBMo8zATJObW+s4HDCKdmparwa2k8m3ubkwMvPmZSrnE5C6CfCGTVzbjQXrc8L5/P3ik5gzsb/PfVIelPcZxxzIbgrAaXsAM7FtFf3C+7VedBKph1ha5P1yA65TC4OARUl44CI50vHWZYRI0WelsELQXoWzFX7jAPlu2T/EwwHT
 atoG+3BQ
 qG34BZO1LPr2pOsv0iT96kpO15Cy1gtLyKnHKpDCEc+IS7ra08AfJN9ut5dYlm2MOx+9HzttVq2M41haIK1w39NCNQ/WYqD4Zg3h5w8H6YqqTyrZuTm+00b+mEH+Dzson5fSGqkXNCxnqO3i9RIewUr16DUZd41rnsk+erLaNtSgbK7Zb+zN426CRCvmZ4oG0sH1Eb7BP6VCVvyAF0BiJJ95B8R+gBwratdrK5DsJXUc35gL0xuLbn0jHkC9obXrAOmjmn6nUBnOwagsq8Qvxlm/E3grg1BcYymDfG7+7uSpEdbHAwuzOlVhDSbWNGkvgdUYPVhq8eufQxB3gF0K77yjBAYU1LMBiSQyU2DrMhx1Dmo11jOCDKNlQG9ntT6yXhMigtYBF/PgyDAvOG0Kw/5CzoMwl5MtMdjSWE9WoOOzRtpj4S6f3dVudB6YTMKNdlzwKFPXbFhzqGBzR0Fw529xDbgpyiYufuXsztyPOUtWsQXcEOT+Z1G+aT4JLzhIMo8tEtG8nteH8ylKtXI1o+toPLSkR5lDsPVmBTvJTZ2deJ8Bjj0hmHtRA8tgA6uLFttIRIjRpCGgSRvx2utF405Z44V/GgfaFJsZomId+T7CrIZ8=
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

