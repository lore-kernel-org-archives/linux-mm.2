Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70CEA606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6ilnjDj
Received: by kanga.kvack.org (Postfix)
	id E96196B0717; Fri, 11 Dec 2026 08:44:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6FAA6B0719; Fri, 11 Dec 2026 08:44:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAA716B071A; Fri, 11 Dec 2026 08:44:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5CF986B0717
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:44:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BEBEBA0AC6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:38 +0000 (UTC)
X-FDA: 85531822236.06.C2039D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0D452180013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:44:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6ilnjDj;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996677;
	b=fDS/MXYIEnBj8DoSO3IRzmzC0djaB2ji3Mzhp3DNziup356IhoFXIooDUwiKJuvqj5Dv/I
	Yv8zeuypJTCgEh5Ua3FRacoA0aBrc2UsDD7VplBVVePvm8PyVbjCRhriBH0YrmASF2nhfY
	BFAg+RGeJfm6lFUzzFylSsg8dZ6DKR4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996677;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7mTJSU2YG8Ifw/X8irA73UdJUcS66Jw5PR3WkyIOk0c=;
	b=VvW/MiV3n/hJ4SMNyeL08oXnicDwsz44eT/xMMo/dfTu0L0fY21NRkqk+PyxHwD0lrMCHW
	DhAD3xsCwC7IXGribMSDgC/Xk7XSXQjU4gnnBSS8YNdRkAVK3wvRWiHgaVw7PVkvE4zqHX
	8r2//hm3xtWFMNqh1vV1Z6e+1X7bLxw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j6ilnjDj;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 512D440340;
	Fri, 11 Dec 2026 13:44:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D52B1F0093B;
	Fri, 11 Dec 2026 13:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996676;
	bh=7mTJSU2YG8Ifw/X8irA73UdJUcS66Jw5PR3WkyIOk0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6ilnjDj0uA6/RVDJmlNQYSsU6i0FoLV04fl1V4IrQAAvDlPDnIlA55aXnRTBcbIC
	 PsktDjL+Hx/ttHtOZ/C6/rTjUAAv92/H198wRMu+f646zVb9Sk8GdHBwXhC1C/C5Ip
	 tFWwXcAX9xiYYPXSVzGNex+EoAE5SYT1+xssX/2+aV0RwHV6Z8afosUajWPNtTfisL
	 /d70ZtYRfc7RL+N2h+6s8VMpJ2w9qtK+Sa7HbHJ7nG/yhkt6c1CU4eAAAS2sl91ThN
	 oeucTFz4n2w7vLxWYBanQkN/HHt3pjw+q34PorvTQsviibOrMeCtHRpIfG9IHUD8/8
	 JoBpZfzhBam9w==
Message-ID: <sashiko-outbox-263551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] powerpc: Enable lbarx/lharx for Power10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: "Jeevitha Palanisamy" <jeevitha@linux.ibm.com>, "David Laight" <david.laight.linux@gmail.com>, "Samir
 Mulani" <samir@linux.ibm.com>, linux-mm@kvack.org, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "SJ Park" <sj@kernel.org>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Usama Arif" <usama.arif@linux.dev>
In-Reply-To: <20261210134202.1595683-4-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-4-nysal@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:44:35 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0D452180013
X-Rspam-User:
X-Stat-Signature: kcpjmrx1fb4cscmgkt1ndmg7ix4esu74
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796996676-649757
X-HE-Meta: U2FsdGVkX191DBu9bs1PVuttWE/tsvSYk/Ekw+hGV9fACdUwg3kQDPNVuMQ6Q9V7HAu1jAMynAF6u8iRONkcIFkmfFzGH/QD5IobQQhlmL8UvP3uFPINbogtfIlkKkC38nr0K3SUczUTcH1qGQ5x6agcatJX2p+j+Fv6Ie0wKCL3sGk1jeKTulKyqRW4j45RTOthW+2blXJjYFfWbMIfPUdVNZ3zHP9eXIePjW1A/nhSy4mR+EgMcA8cGSQALlyRy0481SruwAwkG9e2z4wQHykp9RxFkFND5uoI+Fzx7o+7b4Qvjji4gs0cpFVG6nWfo8di79ckRuiwjPvyNOeLVKxjnaLJ+4dWOJE4wVgZoHYVCZyllY95fc2qKK4wDr0KyWFPN1MmGDLazVzv4TZXfXUQE+8+AX7YimmgRTANHQSCPOnRrA+WMsNl4hpXWCwrA6EYDz7X2kltTPXMXwaIKg+clPFTJyvaHbOY/whMZFAlplPCS/3Exd4EklyadyInP3NCFr35vuL9DhYnW/HSiR8GR62NzWqNuytiGt5nxfcSHwGMxlLFGuOzUcWGwXZIksks/qABF0f7iaXOfI3G4JXhbtIuNt2Mtij8EwlkGfaxACQz8hUpkhdysEo1qjojAna0o6o8g0KaY64sh7hI2UnJ+fJO9MAA8fLmI3swElZiXaPidwBnHgHc5f7loY7kxpuXGpzRx6HCIugH9oBfaAiYopW9WG98KSIQKpGHWYc/E6RJZH9INnaeTiz/nFDS3RObytJNzhmp2FUqyQOxWx0bjxtohN18zYv5Qida2tWqR01k42SEcj5N6vTcrUtqm0/ojZu9V/4HXe1zisVfC/JCCp71RIEZSoo/IQohqKJBmVsKgCI4dBgyHZI004EoxQJMWKTFAsmeguX0rPZVFIcHbdtcSX75XhKn20ge0hOGa3xRjnLnn0cExQq5c6+vXuNH1QgApifUCr5VaLb
 D/+3m2Ht
 TMrWJva5I8avsd/XRfVYSBbsJt0qUa8WGS3WKtA77PIO4cpQWXCqTj94lDmNXP/VocYTjTV1MC4+CV5ojixDduEOm7L7OqS7ZCIT96eMQr3S2b7pQTr0pAQBeKfcPHsrIldhluJXMPvkApUlZaDYCYrOqNgCI+zLxNzEbV2+l/rQ6f0Cm+winaW9nxLADK9736CsnshPscs6iFr6SzxWan6RGI0c13u7nHgjEgf1a7uHV2lAEcnabunICSk9RfgtW6LqHtKDcW5Q6dJjRolGJ3/+eNLyxXichg3jPYFIRBmOX5K/okAoLAwK7FULUrdh2gZDsntWXu9gIUgvE0S0fZy9vxSShbcglsJ4kyWtOT/hEEluYnxdsxy//yaznxyffQpYzIrQEUUWAuC2A1cJS3iDkqObC7G0sCPVDhsCnV28ta8HFbFtvqtFCtSaunKNVRqVdXujQPpjMpxQx5ZrzQyhKoDR1x8RrtsvguCJIU7+zINKmXYe/zaMbojA+tZABWWizQGtM1FIU9GMWDZxV75wm9kHOpaiKtIPtejzGPWpmO9oMFfcquBndfhATKic4JmFnoLnoS4itB8SMqFAqrgMNRV4PE5aOUeDOLkeTKk0wI2aIn4+Iw0afk8KvisGS/4CCKmgSrzXbfh603s6hKEJ1dCIyqfMepINpwD11Zp5AttgZw9EZayTaQUahSW/eYcXUzNDczwXulSXaYX4zSYALCznEIdRjl0HxJFG2QcPZAuc0f8M9DNGwRr5GYRVF7ApX2uazxvtCKCzF4F4DD5vh+JoDzHzgYDmzDCbkZJWmWVPR8uuvhNZ05WOcRg5+OjBVOSi4f9lezvmxAVWQXrKlgdcvdlwLXDdIbEUo5VovJ9xb6e2GzIusVuAm4xErM8qZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] powerpc: Fixes trailer cites 4b2a9315f20d instead of
  b86cf14f240e
--

commit f734230d77ec5dd06f74c3318f8e0f07860113b5
Author: Nysal Jan K.A <nysal@linux.ibm.com>

> powerpc: Enable lbarx/lharx for Power10
>
> Byte (lbarx/stbcx.) and half word (lharx/sthcx.) atomic instructions
> were introduced in Power ISA 2.06 and are implemented on POWER7 and
> later CPUs. Select PPC_HAS_LBARX_LHARX for Power10 as well.
>
> Fixes: 4b2a9315f20d ("powerpc/64s: POWER10 CPU Kconfig build option")
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>

[Severity: Low]
Should the Fixes tag cite b86cf14f240e ("powerpc: add compile-time support
for lbarx, lharx") instead of 4b2a9315f20d ("powerpc/64s: POWER10 CPU
Kconfig build option")?

PPC_HAS_LBARX_LHARX did not exist when POWER10_CPU was added; it was
introduced by that later commit, which omitted POWER10_CPU.  Backporting
this to a tree without it would select a nonexistent Kconfig symbol:

  Fixes: b86cf14f240e ("powerpc: add compile-time support for lbarx, lharx")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210134202.1595=
683-1-nysal@linux.ibm.com?part=3D3

