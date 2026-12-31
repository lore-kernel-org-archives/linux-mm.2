Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B34CE606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuO0E6nz
Received: by kanga.kvack.org (Postfix)
	id EDD136B05B4; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E66876B05B5; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7BA56B05B6; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A6D566B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 13:54:00 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C6B5E80D12
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:59 +0000 (UTC)
X-FDA: 85605177798.12.EB7C9A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1D64FC0004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 18:53:57 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TuO0E6nz;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798743238;
	b=75AiC7MCSLmmqTLnyWGMh5oyv6cMnGuZiPnGZxFaNNOqX2yU4eJGBBXNwW6LEio8hRk5zV
	WfuhiNqsayvhbszOJQ4bGSCYLZ7tefd60z7VdencFPuRhfuaqtc1pz47cfAAP6Srsnv3fU
	Vh0ScjgY73toq03vg6wmH4oaAVWMLIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798743238;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=;
	b=MT59QtQBVS+3uoJaLyYR1q06BWDJxSBb7W5MsccOemaDHep3U36d32wG8uv8kk0Y0NxIeL
	QKnIfo2WtRkErZcKYhyy2O8TKSiXftXljewIzq9i2RHT4sHcxQzOVuCuP96Tc844DZnhJc
	Q4R/AI1CA7BDYtuukp2/eEpg6NCRr9w=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TuO0E6nz;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57D754453C;
	Thu, 31 Dec 2026 18:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB2B1F000CA;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743237;
	bh=tZVEWSjyD1JMiJcl4ZOXmuo/dTdK2K5Ot7mFj9C8TRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TuO0E6nzZ5PcKANdrmg/c0zDefyPtp/OHeY1B0BCN1TK+KGL8TDFBEz1neA6gt3+J
	 1GzJMnPMubb+5MDcl4SVGdenIATPqIV2iUBgflSJL04sc/1xufHmxXtmYXD8VfWCM6
	 7AF/qgjf0gynUEbPDa7A6gTj9UibJBThf5hgZbW+3MO+mb60ws76GZB9T6Ofd0PNVo
	 ppc6BUEje5gHuzWbFKUTcur4vETHpmlYCQCNyyGqTC5lb99SnDH+51yXP287sZ0g0n
	 U10gxI6u2OcfJKX5Vuv/Wz8KkQHX7S3nu9wMIXdzV+jIeVyYjrZQd4/JuDNOlkv4q9
	 ku13H1NOOEYXg==
Message-ID: <sashiko-outbox-294161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:56 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1D64FC0004
X-Rspam-User:
X-Stat-Signature: cwi57gdgy51fanje9qfpthrzjxiyx3z1
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798743237-106321
X-HE-Meta: U2FsdGVkX18pBgzJ3+Kq6yfMz4//+61CFcOENwzNlmltVubKVe+6Or2DyV8MZVjeyYw7lFdce29cs+AeG28su3ZGs/B7ONapsK5dsw/9Sp5RK6AX/i1QBFPb7gZPEth7uURbw/YKe81X09lRDvM3eLDwzHs80xWjZSN95kW4g9F2EaTaGv8WptVTkkbMEnX5rNucwKfuTqVjdPoP9/lbJRE2Q+rIKEJGP6M3Ke1FH2WEkqMCQ8CwMSR9rgGFlq8zNudOV5hn+QVt16BIFrGKhn7QeyPn8DAnuTQoi2FI6GNcnfG6DhxYVI0Me7lGY+D3rAtMV4HLTUfbUVkLMZofP/ke3uyzKHo0xfcw6PR2V4FYCQwRztWTnVh5yO5NASaSjLAIQFpXrlpy4bJTfxXdP3EUhlXyNx1/fWw81plV9XG65M99QdasqUTvgguU2gAn7jLqq9ViQhmVDheFYXHpRs+uKCAjTV4fKwbk5xA4aroVTbBpvZHcUc2XCxZp/71xZuPghWGC30aQNU4zfm+b8ljrYMt8ZavO8zCQp7L3IaWbYbC/ovLr1JPiK2tSlhGs68h0L4wKZ+CPkmcAp7C7I2FGKG+NuqhjcxXtsJES04mRhnjCW6Fi6AFAXj2t1VBQioA3ztAoyYyOLYgmnrA2iURp5F2KgFW53mp0LqN3zVoy9HpDSQtGXF2fhTBB+2iLLLBglMcs2Umm3QsRvPl/F8GOnQ5xVW/UCyYk/HQO3roS9KpiY1214l9DNKyBqITsVVUa4fHHkojwiI4aA9p6BEM8lbzHljo2INaZW29OCkNYACCbfQzKfbvzAeWGmZex3JG9YMxMT2/CJ5w3ZeyNBzIVKaCvVbYUiU+pd3UokFt2S3o5++G4yqFreRjjkVKbe9FOb5EDOJzPIp4SugLbeXFshlgQpfiA+nm2fkKNH4iJ6rUbu5SnHjzRrN+aypehro+L3Vdh4mYx4nZgP/c
 1JN0VPNc
 yemRlenCYWzWLtfAXxbtDV1Tmt6RDq7nLL2oDK9ALUNKFeDHMn25FwFeYRqAdHWsxJvc0/rpzHxalw3BhYYa2ydMU9+MuzqEHZddVjbz0lbGVdmlCrO1quiF9j+64W6v3DEYHebR2YBAk5Pd4vz8IEzc00KW4vbaT5JEoQT1+3dd3hZjq5is47GsKB4A1YNr2QXeIXsRSKz/hRLmRzv+1q+phG8/GLqNGv/zFhybkPcQGyNWhvv9mxHf2ORU4OMza3jiQ1dGIqexUAt++Xt0HiTM6Hj4MQf9D0uxHAcxRsYDmA8pXy4Th0Y4dLFuRqwIo+wNAkZ60BYC4ee48did+GFI2dU6aGH3rm/mTpCm1Q69LbBbsKVo5FwtFt2sh386N0hnUTtId8YEXlY4RPivJpuAxGyQ+hSYuo06ihGBLlSnPUcVA1gBO/p5RGUHIp6E8CqBTEENpwxAbuYJILQzYOvJoOiRm0/k5+wMkNSqGYc+uAtPxAx/JjlBOWxlNLxRzR3PDURW2pi8eKGU+/YTbPy3+nz0jsWw6Pvevz336kY+WJTiVj6/+gITb6gbXIj8KZmB/zS7X4w+GV3coOxj1NYSePsp3v5W1G1wzaUPg+tVFC+XPLONrtpikC5P8hdvr2ImSUD+xe+FN7WifqEXxw8gZdmL/6R4tz9yz2/eNAdB42RoEzkvyV8q8vXV6OpWqIc/V4M5FYBifLUmthTpYRlDJ/ODdYVK3FGnj/9ZjViRe4yW0KY9SsBrcYkkD5f+W7SAbHxxVIMGkhKU3A9pPQ2ASMMANwJnViF+GNzeP6vPcA543hV7y33jcw4aPZGNWd0RoKxNtGQcKfvypnQPYFB80XzGSodrNUvPvxdAD7+ZPX1p9vehRtu2ijTAy7M0zV0xN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 0fdd47877b669da6baf8a87443b007132fbd77d5
Author: Pasha Tatashin <tatashin@kernel.org>

> of: kexec: remove stale kho properties even without kho support
>
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
>
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This looks like a bug fix for kho_add_chosen(), which was introduced with
the #ifdef CONFIG_KEXEC_HANDOVER guard around the fdt_delprop() calls.
Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D3

