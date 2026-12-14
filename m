Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C0D7606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSfhhM6f
Received: by kanga.kvack.org (Postfix)
	id 23ACC6B05B4; Mon, 14 Dec 2026 15:09:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 211186B05B5; Mon, 14 Dec 2026 15:09:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 126EF6B05B6; Mon, 14 Dec 2026 15:09:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E72A96B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:09:24 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 81A0A1A0820
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:24 +0000 (UTC)
X-FDA: 85543678248.15.CE160D7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id E591E80005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:09:22 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XSfhhM6f;
	spf=pass (imf30.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278963;
	b=NDFEl13VCQksNeTQUqTDC7yliYAWMyZQb7i/ht7eWFwAlGdeE4052vwI1eqs9IYFtg44z4
	jMQ4SnEDeEHJYS+cSLkBf7gdwuI1TUWF1owrjAzqc6Z1Ub6CYZig80MyPizKYxzfkYifrI
	7wf8HVfze7YSPKeAuq/rf71Ky0vKXgU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278963;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fhgAf64eY+AM6KUOzlTTYPybEbCdC1AHlMmMqIRFu0M=;
	b=e+S/kCoxHtL8lfV/JAmkb6GQ/T2hO4Swsh41PCB+AfH7JNJGJncM0sX0pALtfI1CIfwZEE
	oq6uTt4K59trcW4Ua0NZxje027MS3k35DJAtddEheGiFsx4WKjU85jpTUDFx9fLYPDdmLK
	Ebp07PCKalzZCLH4lr0dlB92cyGIz9A=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XSfhhM6f;
	spf=pass (imf30.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB4B761D0A;
	Mon, 14 Dec 2026 20:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0641F00936;
	Mon, 14 Dec 2026 20:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278961;
	bh=fhgAf64eY+AM6KUOzlTTYPybEbCdC1AHlMmMqIRFu0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XSfhhM6fvNj/zRnhSkkgpkz/lNZXWNlqigVtXprk2STcvVec8o4PKH3cnv8Fbmwmm
	 oh9RbQScd6A6zN7bW6k7Dx9bS756PZApfJYrNyyneHvM2sRTNs4Pz8bOo9NqjcHzIe
	 dVq546pC/2L5opgx0GDiIHXyc7WYFQ0UUnv4cNlvIMdHY2/ni0rnZrRxA0Yr6VFH/2
	 FaWMlAYyX+6HHopIAeVh6+6kN9Hvvop0icLwkmk2zKop6PDFFnr2m2xIeWvH+v5Fbu
	 gs/zByPk/2DFsfcgIIKXRckmKEFCVL7I0qIPnWMCvCp2+rwHfzuL+jcOtSAFi466Qg
	 zN2ZEAHJEDEkA==
From: Sasha Levin <sashal@kernel.org>
To: thamrinjonathan@gmail.com
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()
Date: Mon, 14 Dec 2026 15:09:03 -0500
Message-ID: <2026-12-14-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax_ABGlLnMbfTdoq@gremlin>
References: <ax_ABGlLnMbfTdoq@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: E591E80005
X-Rspamd-Server: rspam03
X-Stat-Signature: htu5zs64i7tphqqegszyd7a7rray6r3q
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797278962-425906
X-HE-Meta: U2FsdGVkX1/w6uhGE6bpfoZay1HInG6BI++zjqIRF1IpnQzkWirDjfCQ1vxllUmw5sG/SYGxVi7DDn3qy0/0RIlcJOdHgyRk19wn+hxJTrKfKhGa0rJ82UfF+NuRdcpDXGK1Cle7eK2JQPtzrxOmyFX341vYu9wq1HPB2DvYxqOxhS2KFtUXhfqxDdSF+U8xLgtn3mjNd9ojzqEJrQYY0BupfLdNfyTffAA79wTTy5xUVxC2BTOelcmem3PCV9+QQ0ilbLSL3Pna7B3PpTGJDdS3Us8JdIX1bTkXeL5YrnMdy+gyPYNa+e/OHhvbFrxnPnyT+30TtvHzOeXDvhPE5O2A+borRXaj5Ng10iJvjILOyLS6D3bmDL/WcIW24va51/Zv3VAv/kLyCRTsksUN95yrRJDO20aSnIH2wgfJ74NzHrEtH4AEqp3cjbIe4tfyP+SdHu4R1T8T7au1h5QezlRtbs6CXIAua+jTpyTezi7jl1MeqoocFhnUigr7+Sqb/lvR7rb/9j+OjQUeWLW+6QyCyD1c3Zet6nLee5hNH5b28NPvh+XjOKhQL5oY1dN+5KTmyQPFXSnP0emQVmHdJCB79LF3GZExfan8+aXrvweQZEXmq/UlrOBx4hb4/3A0qUFMlUHxmkB3wZ8dYkX7SMsISwTT6AaVO7qMF2Aal1xKFHSShv8Er1FVwZo2rMGxJPZyMtDR/dI1bGhNHoTcb5JKs0/zSIJ6UcK9NLfSx3uUoX3Ij4risMb3VPtstZwPTY722X8SmZzd95mVoZtzU2q6P22Y0FFhiZiH7ObaII6FJLmfaElnRtRq5UPPl06dQnOJ7Lki+pXbVsdpjq0ILHauhboqwPZgC7uzdiaUjQBWPerNoUlAkt5lkqCe09oaaZ59KrwhmQBGwie+ewhcjfSEvf+3YXUdT9nwOEpgcoso81eeHJSVfEI3bi7u+HamQvLLVTtNymuqroiyXT4
 fV/Dq6VO
 yl1HOSVeoDbmyiCEgINbCpZmXIlv796N57/MpyU8VXutOVOilMyT5DLT1iAmo1tJonpel2hb3dzpRERoBPTbId5BDGk/zRYKX76SlVbVF6qjQbWvyDHDDT58vUFVK9hyxdI/3lxS0oOF+Sy1H8yzS1fSLBjca4X6MaLgbh+569sKhTeN111NwBNKrR0L7xLfCRGIct6AhP2IZ4OadvaDefEtKAFr3lU5UokJ7Q8VJnDiTKnzx1hCdwkdNcv28eZHGz92L5oVyLGkBrpLyx/WjrGhK4/tLsNr0p1hxEsQDsKXhwHYaXkIUZBJfPvEoT7um9+EsLJumpzPeDjwwPAsNPeVrSZZEfgQKp9Rpe8Fpmx++83I+aJ6VVnloxOWxWhGOMSdHACkrLYmQAz/QY9WeJgGrToOy7izSvulGKKjuiQdRs1/VsT4UVmSlcTcYfuHFIImBNl5M0/iX0iKEWAlf/ki1xDGDkHkYvDPXrQNS2v2O0PC6gSgK1eDP/kaCDgK6XWNXWvcVS1nfi4OvT2g9xT18ag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Ahh damn yeah, it's the merge retry we got rid of in mainline.
>
> LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks Lorenzo. Queued for 6.12 with your tag.

-- 
Thanks,
Sasha

