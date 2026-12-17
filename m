Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66744606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnLndzqz
Received: by kanga.kvack.org (Postfix)
	id 78E746B00EF; Thu, 17 Dec 2026 08:27:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 765D26B05B3; Thu, 17 Dec 2026 08:27:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67D2B6B05BA; Thu, 17 Dec 2026 08:27:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 39FA56B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:27:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C9AF040247
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:27:30 +0000 (UTC)
X-FDA: 85553551860.24.18BC7FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 10DF6A000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KnLndzqz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sumit.garg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514049;
	b=LMTiZuMWrsi1rhXP+pRPpMQsrCBA/xqZqGtY1KhZJKpFrFzvJ1NAWT4YNRu8qm4E3IHLP3
	CeDINyYMFrlLnxEMfYDBCnZ+8EbsUM81YRqgZfeA+FfTaFQbTGC/RaITZ5zQdatcOF4EeS
	AoPR9mahE+K+z7A2gcmkFTyV7Vzw/Mc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	b=HHqDVWNT4LOlwzqyGo89Klv1GUNBMNJ3ze5TjBA8792XV+i7sTTxz7xziYxPYnovHI9c4H
	CxhQXNWVu5ogVJOJLL9ddyzEKyDz3+PQh0ekO+IP1egDYdDuU0egUU/cAzA658l/hKEbks
	np1hepqrtEBHj/YJxud9q/g/PkiT3J0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KnLndzqz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sumit.garg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AE5061B73;
	Thu, 17 Dec 2026 13:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650AE1F0156B;
	Thu, 17 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514048;
	bh=+EHxkhIfJNVYAhT48qNOL64Ul3RGbC6oqF0veQVXGP8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KnLndzqz74kFgKYLSWCuzQyWUNOgqGolottFKZxJnAvmE4/CLuLVVSKuoDzbo8CM5
	 Q7rHDrC2+kLLKWIVovNMPnrGvdB0uFOdYMgViHLTZ/bVzekXCW26VF7+7EbQo6+Yq7
	 9/XaZRsxhyHSl3xsRRH9YaHB+rnkIoUWJ+6Mws8voz8kUc8E8N6sZ86les0YpsQ5LN
	 qgGsfX9MQGeUL1X0AfVxvZhKjYOPyfo+XWED+f3PixQ1Kgiif+2Wn9q+0YWzd7WZ0e
	 mCHvIS6ZYYTbEZsZyt+A4ssYdHS1sQQmx0z8T/4SDseIXOUMTVknzPzlQ+tmYbGPRk
	 wX6f2YwWba/4Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, catalin.marinas@arm.com, 
 will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, 
 m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, mark.rutland@arm.com, 
 robin.murphy@arm.com, hch@lst.de, ryan.roberts@arm.com, 
 sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, 
 david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
 <aw_sAlZK4LKIF2BN@google.com>
Date: Thu, 17 Dec 2026 18:57:14 +0530
Message-Id: <179751403402.126338.14852118337622651501.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2944; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/l2jN4ksfR5Y7ylcv2P6ftvLYIpQTA6FAuL6HSuOwho=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVH5vstHtdyHLD9kfr67Lv2x8oV83sPTbVX41ZpvWDv
 teUeD3FjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIAV1GhuuBwrtf9gQ1/lXP
 NNrJd4Znzss7CwKj2Ra7/ptbcDSrJpXhn8IMlQ8+f7/um5NlwsF7MannSlBpkuDT/dtKywWWn1s
 ezQcA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Stat-Signature: zrcj4ozdhxu93b74gchxtw7rzp81n18t
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 10DF6A000C
X-HE-Tag: 1797514048-637504
X-HE-Meta: U2FsdGVkX1+dcEfk8Cbgewiqxk5QYo3ULgV8pY4xaZRZf0+KKycZhIl59xYB5ROjoDPMWMkl5Paig+31TbqpnHPL93dy/iC5zXdfzS+5YfkHpoRQHmE10l7WzPb6QwWDpVDYgxjcOAgkLJAPXAxqgTIgfplvpYRo9i3PZCBGAI1E4TMFPNyR2N3N0A+qu1dZ/sqm1iowSzYcS/GciYm9MCitwzic5TXtyOdz8Pk7GuK1Qpku9AM2djAbK+UBNoInkRAu9E8epDqy9iKOWD5axLcvVhjj+lzdF5B+0larm73XfUIXoPAdjQDMAlQc7uSutWDqMRRi4rW/LrKn5pOEGkNXzR9cC8A07VzeI1AgGkC/PT8p5wg5ROtYPezoWvK04PwCXr56P47pDS1pbPpH+CjRYw0CmcZAycdmp0UD2AfSW/j7XoUkSSbo3Tqi30pkh9acJctl46QNgF2ig1mqhd1Te5Qzs2SKS1GgMqKAyShBOjuHaGSJE11zqXggiC9z5wJYzOfIEFVtYcSo+bVGHh3rbR6ohURA6MHRGBTgqFDMTzafI2a1c80gZwkKAAd/aOqLMnJ1UVKUT1yW4NEY4Q4N6kBsRjAX0DtpvxAduLW0Vw3hssdIFgQ1izb4+vi9Djw4b0WVUtWDJx/FaP+L+a3J1RuJNtpK6YqMT6R6N0FLsU6D2cGNcYgKfUMv64tZ0mqLjoJ3+J1G2KBgYd++52u/D5nhCVDNV+IsSUVyzeN5TT2mvOdt4k8R/hjQMI4A88NOHd4kLrByY08wjnKKcuG5x2HHTjwC1HGSHsm+8T5qMG6ZOodqtj7DLUL/nZxp+Zi7Wjv6V4UYFdI/gc2X+D0K7sIdYPZepLCK3qN6ZltI+3+mBcvdogqdQjhua/GVIUm0YMJILgfhseXy45a5GKTvyyzuryIH7AdKHYOnnAy6GWA/U6+7truRQhoU/jzWmDW8A5lGhuo/P+QAUCD
 87/RMeAE
 2BiYY5LnC+SFL8HTQfrmzxR87/qqV9kplNIsn7G65zktWRPyRoiXQI5mXCb/vPKw+7KDS/EhbM+nQqy3KsiY65mkM9jEf4mMdT9butfDs7Jk8lqaPbIHN4VVTNIgclND8RtEgw0PekBuSkSg1UB8Yzl2iOpvAGfYywI47gdxrMJrRBvudqIyCLIQF5zmQbdqWYwF/N58szsfwe9k1Zf+CIyPWOox+BFMsj0CPOamrPthEssu1QRqRavZCsEg1/5RF9fJ4pcUM90S6p5rl/UpNdGKI0A4eoqFdFBN6Cl7339wqwTPSj2Nie9bpnr5wjDfRCIJXKFW4+LA5pRi7yDR7yIfdrqrEIf3BxqJSo8NcMiepCPVbxMKDdzg6R8W8C+VXYmRDnhG92C3519sfEPgcTcxQM+uFvAMQgTt++uhL/n9xrQwo4gCnUXWXAq7UUMrP4feNjQknSIAYsz0jm5S56dNeYfy5cfEaOXunohGi7dAr6afegHghjdJc9r1Ax/BYk8tnWdp2Ae4ZTq2IvDxBkHWxD9lBtpMM6nqCpjr7tpPRt1vo+gDaqeX92uoKbUp6eLbd1DkHKjSeRRZpYB9EmG0u211WAMY52xKnhzFNALqqFYo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 09:59 +0000, Vincent Donnefort wrote:
> On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > > This series is a follow-up to the discussion that has started here [1].
> > > 
> > > When memory is lent to the Secure world via FF-A, CPU speculative
> > > accesses from NS to the lent pages can still occur as long as it retains
> > > a cacheable mapping to it.
> > 
> > One thing I forgot to ask during last review, in case of hypervisor
> > support like pKVM how are going to handle unmap from stage-2? As I can
> > see from code pKVM doesn't support FF-A lend calls to unmap pages from
> > stage-2.
> > 
> > I think overall it is important to unmap memory from both stage-1 and
> > stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> > the secure world. Is there plan to support stage-2 unmapping like in
> > case of pKVM?
> 
> Unmapping from the stage-1 is enough to protect against speculative accesses.
>

That's fair, I went through the Arm ARM and agree. For the host's own
speculation, the stage-2 is only reached via a valid stage-1 translation.
So with all stage-1 aliases gone, a stage-2 unmap doesn't add anything
there.

It would be good to capture the reasoning and the ordering requirements
in the zap_direct_map() kernel-doc or the commit message though, since
the speculation part is the actual motivation here:

- A speculative read that hits memory firewalled off from NS after the
  lend can raise an SError, so this is a real host stability issue and
  not just a theoretical one.
- The PTE invalidate + TLBI + DSB and the clean+invalidate to PoC have to
  complete before FFA_MEM_LEND, as valid entries can be cached
  speculatively at any time.

> Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
> the original intent for this series. The hypervisor really isn't the place to do
> the unmapping. The platform should be able to work without the need for a
> hypervisor.
> 

Agree for the speculation part, and the series is what FF-A expects from
a Lender when there's no hypervisor: lent memory must not be mapped in
the Lender's translation regime.

However, with a hypervisor as the Relayer the stage-2 unmap isn't really
optional. FF-A spec [1] makes the hypervisor responsible for the stage-2
of a Non-secure EL1 endpoint, and on FFA_MEM_LEND the Relayer must:

"Unmap the memory region from the translation regime of the Lender, if
managed by the Relayer"

including any DMA capable devices assigned to it. So that's an isolation
requirement for pKVM's FF-A proxy rather than something this series should
handle, but it shouldn't be dropped either.

Also note that at EL2 the EL1&0 regime is out-of-context, so the hypervisor
still has to make sure lent memory isn't left mapped in its own EL2
stage-1.

[1] https://support.arm.com/documentation/den0140/k/?lang=en

-Sumit


