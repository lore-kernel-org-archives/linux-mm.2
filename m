Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E470E606A699
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojUp+GBL
Received: by kanga.kvack.org (Postfix)
	id B52A76B05B9; Wed, 30 Dec 2026 12:39:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B027B6B05BA; Wed, 30 Dec 2026 12:39:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1B896B05BB; Wed, 30 Dec 2026 12:39:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 83CC06B05B9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:39:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF0EA1405B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:39:54 +0000 (UTC)
X-FDA: 85601362308.06.C020037
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 59AA01C0011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:39:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojUp+GBL;
	spf=pass (imf18.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652393;
	b=I9/QTkgHDAtaFbXCuGjwmSBW2vPLETKRxRNWSotBykldJtQLJhFjALnQEiZ4zfgY+TfLQT
	UPtUDZpYlZqGmra430HXkL+WQBqjKWTHiRD+6WwZYnRS/QQNiprzPLd9PNkNKTfYu3Ui6o
	gaajJtLoJioo49Wmf3dXtLBWCILLtaA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XUjyyqVMwe1PFzlE0FabLNCqipafkhgup2Yg9gUvCA0=;
	b=0TF0F72vqbhtl0WdziTuh6jtXrtG+twBJH/oYTK2vaplG46EmahLfYAUKkg3jeyEREvU0F
	rduQ1nuvTcuNuEhSXhiRwb4etbi4cUiAJOwH4snXDpmntKpzf33R5NKVm7cu+RDIzaBOD7
	sW4iwXmI9GLho+vI7ls1ZO2SKhBmlKA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ojUp+GBL;
	spf=pass (imf18.hostedemail.com: domain of robh@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C935C60D68;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DA911F000C2;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652392;
	bh=XUjyyqVMwe1PFzlE0FabLNCqipafkhgup2Yg9gUvCA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ojUp+GBLVHXqhpELJdEJRgl9kD/MAAfCtiP2TPDzI1DRes+yTSHx6lbYpju7uH5VH
	 ryEdVV8jY9TyT6z7h5mKCkRxGlDmfHL9bpYrj8cJTUET1vqww+T0Nu0gvZ07xQqVhx
	 xb2UghVIVaZ08f0D8dMu53zPmveVAAwNcf5fXPhV7BUofGtTUaDr732rBQjNysTLb1
	 xR7pO0dPAVJEwDBRyq6TpURU9S/EGeTI9PyaI4hs1hZyfKz5gSTz/VXFVzR1Kg49YS
	 mMMfdpysYtQ7EOHN7dMIDNGTGBI4jTXduukLsRegGcq3gXguqz54zdZ9DdWc3+6gLF
	 7S9flzIyHoh9A==
Date: Wed, 30 Dec 2026 11:39:51 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: regressions@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
	linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Chen Pei <cp0613@linux.alibaba.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>
Subject: Re: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot
 memory range
Message-ID: <179865238866.4194206.1482172358576838861.robh@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
 <20261229150506.1644-3-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 59AA01C0011
X-Rspam-User:
X-Stat-Signature: ujeigxjh83uhecbjotit4ahmy9oagxj5
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798652393-367165
X-HE-Meta: U2FsdGVkX1/IG111aqFmpS9mpRa4mqe87lknnq1k6PFyBY4j5oqcQ/KCWmBZuUjXrlRUWom7b3wQB2jU42OPC5rqEml1Ua5hFly5pUw5at/Zah36GN88JJQNKJ3EOGnaSQiw0thjaSOWJUS5Jn8fYl4wmRPVTNeSfSTFIA5k3XrwYdf6E3MDG7vflqnGZ8m+mzH9yGRdCF2Q4zBV8AYISd07fbiyrO9ORxGsb/ShM0qNPq+6IDNC77hmuwnAqAMC951CdtWB+YUtHyRY/1feFdZI/n6q/CQcZQbccw0+CIcQTNqbIzwiI3HPWhr/P6zonBlu95RYmhi+hxhNlOsKTKPoVb8ImJQHVQCgCokFess5hnStaw+WxGpbB79NBEO8THdYK5pNbhgxG9UWn1d3VAUnIDwUgtoqt4MMcdbIZIEIyIdrfyDux3A7xVmvZzvf16Q4Sa4f/BJRl5CSde5HDf6nrEa3Q2htK0kRo6Syb1wO22a3iB0Du7gtbsFKr6QhcCE2in9TunUWK6CbfGDiM7u6sj6hJs0EL3PKe6rDnyWKhWPIQNl4xcAvAGFb/xyS12HzYkQakkCSpMx70DwohddN/AeFdhjocvp0qgcbWkFFHcPdd/D5OPetfuyXC8Q/IwBVi4CMbu5g/RGOrneQsFNIe3FNlBFVVXG0lO1u/+YPWjH8dEVGLwL/7AM8tSF9Qv2r6zkKouheTzNUVk3ICHW2gIpewX0fAxBg82O7o7cfvTitFx/JQ/4YutdDwKvhDbI9owcSUYLIgxHP1EGx3IEcbDr7hyKaRWIC3u7XfNzK2Oq9KBg2E5uxw0330nqygm3TcTfZSp/UpoAVQX1WrmDFiUIgu3FqtsGaRCgSl2+iaXv+rCFObdasmUJEXtyoPWEI/cFA2ozE2suevyBnvFKxDsO9we5Sa4usG0FThHovHk0AzF8A4P13UTgn0hpJF1i4DiCR849yDQpCFqV
 fg7u0Vu/
 fFxrG/Db7YCo6SxUZWUlQ38QXUe3zvE+jM8PZfOvPUh1+pddaOUgNTAsoE6/Vu2zumlrU2WNFWan+XsweT40SXNHEFLADmpZw8lUS2xjelTWOjDXRTu5S8IQf1qmWBpbzutlhBwaSlhTeAVH3Uxnj+eafEeHgiw/8RN/EudPVseJcoejBj6KFFfUXjakMQxeYP4wxwwYJJADU5uCC53IdOTxRDeaLmvqx74j30Wa5hvaVYW72qnhxy0JyPaSbfHmIbXDTMYU7Vl6N8proi0HCtlVr80mZmSeaZkrBP81e/1f0Jdp/FK6vhgU7Tnfwfl57frzkksu6cJ+s0hbwTmvIKzy4LsJKkbqcdAtbh++Ekzfgdp/GiaoaPFw9RMIwmYPUBjc21FZAvNNiTC4UoISwx1R/IC0WNe8teF5cq3GLj4yFzWnh9vgDFC7TQUYWHzcfImmb//K0mU05URER83wyp5KktAMnd1CVprHmg8t9mvXFTciCl+mKwU2CwMeC8aAv+feVSeXToR/tojUaCIEfPwZ+MA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 29 Dec 2026 17:05:05 +0200, Seke Kazuru wrote:
> early_init_dt_check_kho() returns before kho_populate() when
> "linux,kho-bootmem" is missing, so the compatible string is never
> checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
> arm64, a kexec from v7.3 then boots as if from a cold boot, and the
> preserved state is lost without a message.
> 
> Print a warning when "linux,kho-fdt" is present and
> "linux,kho-bootmem" is not.
> 
> Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
> ---
>  drivers/of/fdt.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


