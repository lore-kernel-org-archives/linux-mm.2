Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 939AB606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 22:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxpxDunI
Received: by kanga.kvack.org (Postfix)
	id 811C16B05B2; Sun, 20 Dec 2026 17:00:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C2656B05B3; Sun, 20 Dec 2026 17:00:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FEE66B05B4; Sun, 20 Dec 2026 17:00:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 550926B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:00:29 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D3655A93BE
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:00:28 +0000 (UTC)
X-FDA: 85565730936.01.D344BB0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3558D4000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:00:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxpxDunI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797804027;
	b=iEYBKhoOOIBLSVWVlTm20xNhlMbln8IMpy7fLK85x8az5ciWMNCIKQpZIqtqIh2V59aoJZ
	uGrUnbWWSjU5LFdZBXTLhqSjj9KmtHKV8pEXN/uG3i5QfueoVJRwntOxr8AQXwYpXlJ5BW
	YG0rR11KI+RMBOrmaBnZXwcNPuHiZSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797804027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hAdpocqREBWzQxK08shBoMgDAmnV5eeunwtsNSJBH1A=;
	b=reXApxxTLSFL5+cT7Zei00NPLlTHYkEjCFVLpPzK0fxnstjuQz88ou7rqFiPnKV1Bk4a/H
	jDEqZvGeyKFzz3j5BH1aCYm1L4lHF2orVoC3dxcoRpx2i56ur7AGSPjCH9fRx6TVhLOGXw
	R4hjELVEW+Z/P4ApN1ugQGGGtsn3V6o=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxpxDunI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B861260222;
	Sun, 20 Dec 2026 22:00:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4303F1F000DA;
	Sun, 20 Dec 2026 22:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804026;
	bh=hAdpocqREBWzQxK08shBoMgDAmnV5eeunwtsNSJBH1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxpxDunIOzjybWi7d5ofXlQW2Uqt0Ath3gdPkTwJUz4CnhjtLQzVwrwoVBvPIspfj
	 U7enVTL/NPhGO7arRTlzh/RhiPP/nRNGmyBrX47fC3k/fDXSigRRxQeX/z8JMXIgty
	 BnRNO+CVMJSPLX0CcPTK22DrPJJVrPXLRnvZBXUB9h9o18x1JRKFsNwyh9s2tO40Eh
	 3hqbVRGgtYQO2pvrmR0c8YROGL1j0eZxjEtwGnExeaJcMvrW6/M61VovG/bYmr0mHV
	 KLa+u0HFjbFejB21xIbxtnMSyC1C1sYeWxw3eeQ+bjWBG8wAYz3j4gBJ+MFCkqol1L
	 KPqPUmbAuEwpA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 1/2] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Sun, 20 Dec 2026 14:00:18 -0800
Message-ID: <20261220220019.111504-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-2-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3558D4000F
X-Stat-Signature: 5cy6wk9hcxfzdc8xafezk3e9rjywsyws
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797804027-611357
X-HE-Meta: U2FsdGVkX1/2KzzZRWIacYxQwX0hbXHgLJuCr0aG4kzGfKftRDAzZqXnlUpdTT47ZVWI0MA50Er94Zk232j4lwkfphSI5y+R57nyi/Sibwxv3giXrHULiriwDE2gAcISq6rOHNaITCrXFTRd3nuvfpL5wrtqkvaO8glJ4QilrLnuOJ04ZiG3S6K/y508Os+7HM9isGhd+I23CTsXfgaZsSYXvlnaXX/SsmvDvIKn9fmrf63aT2a6QXskfXEFQpOKps+8ks7xLpSpOUSv8ogHt16LPPSzzkuc3cT0tGjZ4y5XReMQFkmWjWjtew3OW1BZURuW6wugYuvHtUR9EJDt95AcxUJUKLm1xwd0x0ix55n4geJL23nJU9cYMoSwcaQRBbZ4jpG/GPUBAYz0/n5LrFbQI36t7LJ9WnO9OHthyDn9PMdf3vnK3pijoY+i2HoldtFC+myDm5zjlZ4/FLHVRT7I0izD4u3ebckR+FgteTE54IAOg0LvNWYLNmcGev8ITPkOzUlhfdxU2GcJx0cn3hNhOgaRDK6UQ/8608CqAQkAv9WOZYzPtx56LEjteWBTzMNHW/PtFrrCL37C1zgC3p45gSk9z7X+fMe4HMf+uVLdyg57AQah1W9WiryewEK0WqqDU9mWmEhlE/xTey0HPwJnNyhlU7H9cIkMCO/a5glDs9QD8Q6ZRxGpif+k2w9JCTAI+uX+UnlDHaR58q+8y3tDSiAXUQwvlh9C/Fv7OmDSwWTWqjx/RDQWdP0QbC2BJH1SG5JmpV9od4DE73+eNuiuf2uwwiM1gu5nxh+Br93LgZ/VC4HwNF+ZusIV8HMYaW8Zd2+hARODUzOEXXoegMTpvNoUYlA2CnBu3o01pJ7Z2gPxdY4ky3h0rlblT+Va1uZw2JeT1Q9qNEBBHkAoic7iJ6AXqbLhpbWpjNWendtvL+5WFC6rO9PGJfcMNfQRtgP22M5oVPmkdKdhKXW
 vDXy79OM
 Y1vyAFs66dUj5bAt/THeTTTClJvXDPeXsr48jSxHK1DsuBccQ9S93GEp0gOoAyz9z7jxEEZmJinpW8EGJi/3gEdflUazpfF6653ztWxQwJZY+a+uvdlBJtqOGbjnB3a9BiiuUDYrPNf6IssSQyZemPGYXRijbH766dTY8ewEHPsuQeHI1D4XroE8grMxiVl5TCd2aV0YU7zpTsifdVqfTDWXsUzVEPJASFeg6VIFsOIz5PwTQ4UTEbGNlynVpnULbHRYGCQSMQz3FZUwW0YrHykh2QYgNSV99PrUcfvWSET/gG7k4CCjL26043Dj0kef9z6JL3CL9D8P3UOKfbhtNlRbtwiEDl/rwHTTdG5f3sC/YWkMbBVIiuhj0+k9NkfuuOF4JDTiShCcsqZiBpRAXd8Lr9fpELI4Oy7pEsUF6286OyDEz1yj/6i8LHzZrOXF4fatXnM4x9Xil1uIZkIeq2O9r7zqg9dHJQq4LJNMuV8hXOfI41XpZYgFhq8N/JyX9NetGX0CUG34ttRzlmnVoCGTH85mtSuWuMqk7QINWC93uRW0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 11:37:12 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission and lookup operate directly on the global
> damon_report_queue instance.  Unit tests need to exercise queue
> ordering and wraparound without disturbing active producers.
> 
> Extract damon_submit_report_to() and damon_report_exist_in()
> helpers that accept a struct damon_report_queue pointer.  Keep
> the public functions as wrappers around the global queue without
> changing submission or lookup behavior.

Looks good to me.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

