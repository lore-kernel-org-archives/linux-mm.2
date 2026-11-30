Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C512606A334
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 03:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wi9efE9v
Received: by kanga.kvack.org (Postfix)
	id 3777E6B05B4; Sun, 29 Nov 2026 22:42:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34F0B6B05B5; Sun, 29 Nov 2026 22:42:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28C2B6B05B6; Sun, 29 Nov 2026 22:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E766D6B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:42:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C4CE2140434
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:42:09 +0000 (UTC)
X-FDA: 85490387178.05.DEED738
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	by imf15.hostedemail.com (Postfix) with ESMTP id C5412A0005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:42:05 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Wi9efE9v;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf15.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796010128;
	b=1H2qgd4tTqgoNpmz1NBMAOtetWInINHUATrCD7tSbUbn+Wux7wdI/+BMlWVhAIH1bLRig4
	fHqEc86pF8lbMmGzITU3pgSKzG7PPZDUg8x0drHJN3X2b8+WVRCxeO3IvZE6cDTcV4o+h/
	a/6ZPaPuqa57iIuMnzSRjeegl+OVwCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796010128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=NWqCfPMRF643ZTwp2ak+o2DPx/9BXYw1vOGdxMnUWcMn4TrjwCH81Ium0UaZtYV1ZE4g1+
	ExQo+G+QSB8fIXJAH/DZKnXlB+zYVTn3FLLb69/M2zPlSG8I2FGJfcFSoUFqDX2Id/OO7i
	En0MC3Eu0PjBCJz4E+kvNxKkSZCiJ+g=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Wi9efE9v;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf15.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.100 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796010122; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=Wi9efE9vsstoLQ9Jezyv/hm9GfTT4EzNRdT/zUADD4aCCgG7j7bBBqoK96VD+2RS77LZcDmdACoJtNH82ZQBeOvY8nOViM3SymKM5hFzbMTk3r9A252nZVmRnZ+T9tVkFdeX5XMeBs6TwJEUtdknS+pQy38yhz8vLDKE7VDQWPA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XFeJH9z_1796010108;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFeJH9z_1796010108 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 11:41:57 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tianruidong@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	vincenzo.frascino@arm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ryabinin.a.a@gmail.com,
	glider@google.com,
	christophe.leroy@csgroup.eu,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	tglx@linutronix.de,
	mingo@redhat.com,
	ashok.raj@oss.qualcomm.com,
	nikumbh.adi@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com
Subject: Re: [PATCH v15 0/8] arm64: add ARCH_HAS_COPY_MC support
Date: Mon, 30 Nov 2026 11:41:45 +0800
Message-ID: <20261130034145.3949645-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
References: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C5412A0005
X-Stat-Signature: 38jmqs8oqbsha7oukdqhe8fccajx3n8w
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796010125-165555
X-HE-Meta: U2FsdGVkX1+jmE+SsZEQh0K4In7e2kb284XmE7zCmSKxFdwyNuUjukkELVsWrp0g40OBSHPbLB0OLNCczHXZQVksnvq4vOwVj3JSnXSQstxM3OsKr3lm9lLx5LjZ1so+a+DJ26QXG8XZS2WJoef0/qvvaYzYSHSxaonwwPvs2YMS5TKtfaZHTnlT2dbELYhEWqhX/ulRHNZwx5I/em94CPHcxb34CKZwmLQ85/+tJqOqQzpUndwSP8EhDtoJwwUPa3N0v0U0f0YfPInmqT84P5OYwq9eBEjapk/ud4IsdZ5U5fY0ItMRhtYe+RWWt2rO+F8w349+EWcQBcByhFugUbRp+ikdVPE+p2r8VOh301lM9qi1G0st/G/TFYlWDLMgVM8ldRBbnabS0NtdUIY1VHRRl+IYpq0RnngAN9YimzGZcIK4S14QC233qvrYNdhsHiq+IfBHTyRVwy3OoiSfvd94Q8Fo6BXXlw/9i8rR9UpJGAYuUIs3I/6ZhowTL4A0EB9+R30MxWZpXciO6wRM/vSM5BI6YuXrdXMP5xak68j6uJSezq3AUWWZNH1G36BqeYl7v/MfmJHlYc1bieN5xYazRIm1Zm/SlsOvPDoOcXlRy0uOgXRR4iP5njpdvIiLT3rhoNEO4ap827AhJ+yw5LvXDM7rdJ1sJ8vwIIuL3FNQyX2HyzEqgYUZjRrQsdBeWuoyfqOjrDZcDHCCZzxbUyU7mDtkLv/k2fpcKD6+bz7jNUkbc4NBHogGpUsg1u8nxMQ8vhspNqG8iZUxDi/0GZsKUZ/6qO8UkQmvyE8L0+S3AXoneGszmlymVoy9hoJ06a19i66nZ2jl7DZ4e11PnnaULf5gTfAWa2LS4wachNfjRtubKs1hPi9c4fnu5TbdrO9FEEUrVcM+adV30ic0GvNHYzzvDi78v2hlIcpOFwVYF/rS7fCZX07wB9VPIWugXirGItzZyzGQF3zJowz
 T1aaB1yC
 U0EoKdO8q+So+CnzzOiWNvO8a76CcoOjZ7ux/ad/B+WjM5K0PradWZmvwnxD3KIoKELpln36KhsY1dGfs0VNodlq5cOM8m4zyE8ca0MMiAIzV2PXBs+8hSh0gS1IrTF/+BnF9rfoPc6lvKCl8pHHKWT+SZyCsG4oHg0Ny6A/Ms3DGaAp4Z3ECofafvagv3zui/X5ztKNnEMczTv6JBHJUfNSeZFIK3GXouARzU0h2W6LFstaBTJWIr/iOSp+N+E0myoWcHnHgHe5iiKiu8zMVV40ruaCU8UpbXsgE88/yDF0gOUAxGfes3/wrE2uS6EFDyxF+knihl15Hu7JBsUGd7tjXxdOy6rOLKQPtDKR2x/RVKloCEH7rsUBwNudmWA+B89i+83po3K+UimaPYGDXlacHumTvOUIl7l8LTjI8bNFg8zzIBjjU9TdbgGicrUfEF3bBLoEXVQXbYiBvjjraJl+07TrEvC3CulAdro6B68y+rsXxgSyvT8cYwy1Yq4u5PMhqml4KjGCPwqpgo+TK+/4FItvq0cyUwyGll429zU6l9Cmj7zU0ekh8UQuKg4i+8+kb6L9f105ONvo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ruidong,

On Thu, 18 Jun 2026, Ruidong Tian wrote:
> This series continues Tong Tiangen's work on arm64 ARCH_HAS_COPY_MC
> support. We encounter the same problem, and from a forward-looking
> perspective, large-memory ARM machines will suffer more from this class
> of issues, which motivates us to push this feature upstream.

Are you still planning to respin this series?

I would like to help move it forward. Ashok's July 2 comments appear to
need addressing in the next version:

- Patch 5/9: satisfy the tree-wide caller audit condition attached to
  Ashok's Reviewed-by for the highpage return value change.
- Patch 6/9: address the ACPI_APEI_SEA Kconfig dependency, MOPS
  documentation, build and fixup issues, MTE failure state, and poison
  queue/offline ordering.

There is also Adi's non-APEI copy_mc_to_kernel() patch:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

It conflicts with v15, but Adi has offered to rework it on top of your
series. So far it appears to have only automated review, not maintainer
acceptance. Would the maintainers prefer non-APEI recovery to remain a
separate follow-up, or should its requirements be considered in the next
version of this series?

If you are already preparing v16, I can help with review, the caller
audit, and build/KUnit coverage. If not, would you be open to me assisting
with a respin? Any such respin should preserve the original authorship and
existing tags whose conditions still hold, while major rewrites should
receive fresh review. The per-version changes and review history should be
documented in the cover letter.

Best regards,
Jiangtian

