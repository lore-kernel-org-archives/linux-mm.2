Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD496606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGc7Z6FJ
Received: by kanga.kvack.org (Postfix)
	id F40A56B05B6; Thu, 17 Dec 2026 10:03:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F18BF6B05B7; Thu, 17 Dec 2026 10:03:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2E466B05B8; Thu, 17 Dec 2026 10:03:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C8B0C6B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:03:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5B8071A0346
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:03:00 +0000 (UTC)
X-FDA: 85553792520.15.BE87CA1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2F3FFA001E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bGc7Z6FJ;
	spf=pass (imf25.hostedemail.com: domain of robh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797519778;
	b=PUac9HCezPXoVCKEg6X4x6V7EjEUV9nuz9gx27AQQWhlyqb7wj6U3nQUc6LS154akhTbbK
	sxFkq4lI80n58XKSWZKAAM4iGlD4BJZxSM8KEqOwt+iGh3kq9XD2RwxaVTpKXcCp/s61K/
	YhOn5/PVXFXgx6uWGRZHsp7a1rg2zuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797519778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	b=l75HBtfQAN+6EtoeULXG0DYSGN0soMUDXeJawOnOaLyJvy9fSMaNxnOUAiFielFUfJPjey
	orLps4aSFySwIC5NK84V0367+BMjb9ErpwYg5KXEVznOhEJOJ/9qzKgTqrCO8cvwhDXbiO
	DiHM2x8zFUJBrvmHoPDU/gQmwHz1S9o=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bGc7Z6FJ;
	spf=pass (imf25.hostedemail.com: domain of robh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 111FC442C2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E554D1F01568
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519776;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bGc7Z6FJ14LXtQMqX/gRlLUmDoAkWQv+ACdxHXfQ1gO3C40BEk1RQS8ELWHgFw0i1
	 cBI7WpEPr8+IHKsryyoVRB4cnNbTj6MWR5vL1UcrF9vJZtwG+ap1ccJ4ZR9Xj6FMUp
	 13UXo7ckev/pmTmnwutUup6LKifVNHXJzYzHmTdXOvKNVxi6QWT7zeYAxHAa5h+AZM
	 vbawBu7sEs7zX5AvWVyBeEoaDWCQOI0Y4a6RIP8LB5av/KXMA42EwajaR2yBXHSil1
	 h07MqHdGjyP4hnBqVfZLv2BYAHy4EHLE2oP2zB51Z+FOOGtD4pJEy/orWUtv422iF0
	 VtiMRMGn8sL3A==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso1260875a12.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGssYr1iaNs7uAmWbZkkIy/NqiAvh310z2NR6zq1DuFbK7sll5As1jNedhplArb4B2po3oYa5GwMA==@kvack.org
X-Gm-Message-State: AB4q+uFD8vm4I913eDEOpA2VpplDumL9jXmyELFDlgjIAhRMsn2Fxqsp
	ql7FAG5hzwntLUvKpv4vhKJRTZD+hICmclwKbP7UdHtdHTd2+LJVeu8DUvk7CAO0Ii7CyK9ZLo0
	KLfB1C7zb+xanie2U0ssbGqoWGrITPQ==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 2F3FFA001E
X-Rspamd-Server: rspam03
X-Stat-Signature: i19otgp9dtgajk531yowbahjxix74td1
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797519777-264288
X-HE-Meta: U2FsdGVkX1+Q1sz0P9Kc7TN2LZkN9zhrlC++q45ugncwLbMj9ChxMvTOCNzLj41FYEbFBjVYDMXnEytEk/Ekeq5afyZF8Di3dw48J89pWuxtHqmuACERJW2EonPWstdvCLLlU8i3grU4nJMYagbChGMmlz2bHcg9e0zDS7pkxcGDKPmjZd9koBv8vm7maT/mepvdzeEi9kwdtIda6Mj20YfUKfURvCPsMp5T24RGdamn0FGvTDWe7AcMTeEA6BNqiSa/v5x4sg+d6PCxL1AW1/PlGqKV5sJGoYy86a/i1M6+xk5xl6BBIuP/+IOIjx4jK+ClX5bTqGBVAKg/4u9T7LjPqB7JVN2Op0azY+a8Q2UebDTeuPW6NKfoSbdL9IdWcX0Vxe4hjSvpa4bpZtw/q4iAVgQwaf8Y++GNiuqqlx3qCbsDOVA7IVK31OqrwvIti1Z04YYn/Sjpd4zWgtjVq9PAF/XtDebCBGrCzmOhbhghYCoadBJCw80XbWLl1OPBVcBk/deKxle4J47nr6WNc1zZsGJGI4Swl+D4th3JxFaB47nnpIHEE+OS5ZGN3rw++GYHDdNtpwRDVP4oNu/2oWv4M1v0atQIY8cZLLIkRrrNYom2PH+bSgms8DkXcSmyNrY78Psu7qKbRa3EcpE7xiGuypKIvA/9y3KKXiqhT1akuug3c44BUSndrwy0lxM2WZcybIrSlhK4oUyx4wABqdhYO1jRggZCCxISZ+aY1eiaj0uw0QZI1U+vGDK5bNYuUs6ovvAvHILnBm1nGISJSPlur9OxTTy7BTKUBzbzVEOe+F9nDieN/z7WPKhfI8ePGVfR22tJOdLLK1mN7wFttV6D1ja/NaLbuQT1fsZ9sYqDUnM6yYRGLowrF6JxjThfh3zISosIanmCbR7HTOpNGs8nggYvITJ+F595WGKo608a6pb6S2jKRaMmJZDYr2LNU41E41tLWaV0/Yjc4Im
 1dbualqi
 QzOoiIrnuMcSJGdFqGID3ab1aipqEIMULA25wrGC95rO/AHOZA0z1MncJUDVvCmiW3YNpCJA9/ma6XcAnAIGDAi9ErTPN0m7AubG5/q44lX7CPl6vlzW66F3LRt6zlwyO4WH6NM95ys7b30FD+oSwybzs1rnNxytQAQ2sjDm46QqjZPHnxu8lGcFfTb0+efN7p+h3mzcPNyQqOogvklh7mh814iHC26gkMwTnhv86h/wzazVhq+6A7SrgAP3dGH7JZ1mlJ35qfPvzO+ftvCS60HKaawF48r0wmhehCGk922zap8QXBTyGfG1oWJOEShWdSaSw9ujx8g7u053daa9ctgD37G5Ih+dH9NgqhYrbNR2u2o2psBkI6cw4OPbr7XM7ZTD+7nhzHz47ODRhoccTv8JYXJ/bzlw+sTNWsXGcwTgEcpn8LjuewJdbNk2HjraE8gyjoW9toC8Orpv57jDXpPwgSiHB1RZtFxFPpxf3p36J79uhmfEiSmSgIYysg3PV/+xkwc7pEwZFMUiRpVVJHtLfczYwbMThkbYp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com> w=
rote:
>
> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> range in setup_data.
>
> The /chosen binding in dt-schema documents "linux,kho-scratch", and
> no released kernel writes "linux,kho-bootmem". Restore the old name in
> both places, with a comment so that the name is not changed again. The
> rest of the rename stays.
>
> Tested on QEMU arm64 (virt) with the liveupdate selftest
> luo_kexec_simple: with this patch the preserved session is retrieved
> after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> direction retrieves it.
>
> The fault was found with a cross-version live update test harness
> written for an ongoing study. The harness, this patch and its
> changelog were prepared with an AI coding assistant (Claude Code,
> Anthropic) and reviewed by the submitter.

The incompatibility was discussed during review of the rename and it
was a conscious decision that compatibility was not needed. Are you
saying that was wrong and there's real users in production?

Rob

