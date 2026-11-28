Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CC71606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 16:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeCQjzFb
Received: by kanga.kvack.org (Postfix)
	id 2BCB86B05B0; Sat, 28 Nov 2026 11:50:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26D4F6B05B1; Sat, 28 Nov 2026 11:50:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A9FF6B05B2; Sat, 28 Nov 2026 11:50:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AA8906B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:50:01 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 33FBB406E3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:50:01 +0000 (UTC)
X-FDA: 85485115002.25.65F0039
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8F738140006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:49:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eeCQjzFb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795884599;
	b=G9OVcwkrMScHSmiEyUMBMsPF5AGJyNxrRzsiuynT7u6E6QvCZlaXTJFs9hWLAFTKwstHZV
	cwe2wDiIYAh6UAqv03oAY+buBmFEs5kNoMk9xg/7II5V/D1MQyFr9PRlAvRd1Oo7EsslKO
	kIotVI0O+jJXlrDTkp4OKAjx+aXg/y0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795884599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tfzx160I4Qxrpq5WggwMatJFKJTdXst16iaBdeTovds=;
	b=H6HBeN9w9/JPb1OoCrFgai6b/ssFpQstTYzk11YYEoG9VU0FaEPP+DlSt8RIOKtu37fEYO
	mSpbTbwwwezG9gGNKHbgWC3EetgdmYIdZcHVahTpZg5M96nkjoTitOkjjC/84ApBFusZdH
	6ldiaO8lhCpVQI+oNHPgiW7UnCv9SsA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eeCQjzFb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4F5D430DA;
	Sat, 28 Nov 2026 16:49:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F2A1F00893;
	Sat, 28 Nov 2026 16:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795884598;
	bh=tfzx160I4Qxrpq5WggwMatJFKJTdXst16iaBdeTovds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eeCQjzFbTK+SZuvlyY9Lkz5lbpdqLGGzQ//DIAaJ7Ved/GfWuA30xuMMqKhDEtDNw
	 T0Gb4JzX4hHzIz2pKQLrXHpT3JkZmPeQDHet1sm2HRHasl67ibEZHx6dAO1EzrOIdv
	 gqB5R5xHcV2EoMIppheLEY3OEMYSRI9BFmiFqVsWTvlXHAU5UbKRN7pqY1tb55ahBq
	 1A48VHPyah0ZoPHy5Go/vzin+VUqEULPq4pmu8omCmuSZX+rkgyTJJKi5dqIlbh8Rd
	 Oh6xqHXjKl6VrPpRAp+yDsHWP4//Xo3ayVfeFKtFm4n6oKErE6SFidlVvOVeYmVo9y
	 XefRrSj/flfVA==
From: SJ Park <sj@kernel.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH] MAINTAINERS: add mm and block lists to zram entry
Date: Sat, 28 Nov 2026 08:49:50 -0800
Message-ID: <20261128164951.92191-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <awozzzB7zkfAVBqE@google.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: aj4aemzwqu3pyf638dbo1bci49ucwg4f
X-Rspamd-Queue-Id: 8F738140006
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795884599-664033
X-HE-Meta: U2FsdGVkX1+I8tiJp60smdA6dnzXPcaMbfpjBo+5pFyZ02/FPFOc/BFfjkhV5ouwKVyKPzyJU4Sbm1xnf7YpCzU6IjeYvUM6c138UfNRZ5uAUmmQIYHb8+XOXMvZFaHf7PJa/W1hqd0IsG6OBHxIaPHU25L48BxIJn6JglTYcb8T2Hv/yR5SXTMCKwwY8s3Jf5OIQBgERvuCRWDAqlVyeggeBW2X/zNjrBK7ayCDjSjZpC2wMFLpGdesAAV+I3fKzozilbXAlDUw9GEAwnTU/IR4zvPAi67bWz/6QMe7D3pNlcxLZZqT3fPMokzu2fcSrm1y/uvG7cnToucXjG6DOmxpYlZua1/n2Oo6QjqBshi6Ld7t5YzwJaxz3v3P35JKEB6BQwv5vJmRq0Ad2QS+EALF3vh67r66Ywb+r65y78Yi+nD0soMWltSGshCI/ghspiuUMm7bWEMKurIjk+2bsyEOk8//fEaAsfHMNYj00jlKGMPtxzynE2AgpJIj/kMqjfTJjYYuUne4TenUHaLMktcL4G8PANcjUofatwIluvDPhdAMnwLk4Grr+MRJXMuplbs4MSEyRRnmOmRtcxbA27Iguz1eyQ1KTvzKFJzEW97mjEOhsqi7YwG2zx1ZA+72/OWnf38josJ9kiMVYGr9An4HlWKJwUcS5HQudE1EkCOqKofoWbIRm5xY01itfbhsVuTLNVS317nE3IEucJN79Eatg1069NVjTqRJPCyjTCozKByrsuD/yZuiEswAfYXwXQ3qghXjUPgz8RxB5lRhVEviyaz4kIdGZ/Uialy/49iyOYrTETlM1DmuStmq2YaUvS2V3AgtyzjYjKEAx7Mr6q0XphlvPBnp85vNpf+aKwCn+mlwTjs5RZGLIY+jh1sKsbf8fbyP/L4mR80Iz9eaydfn4IBWXexIe/z0An+Mz9opVxnyqSsFaoGngQXuNWfnrC8f46fwO1s6vuiOM6h
 u5fa87gl
 PqrXnKhuvu8NPu9JlmuKZPtDXcxk1uhIfyu1HpPU+0oz21IrJNs/MnC7FyHpNg0z7LXZVvGrKLPBkaFXEe9WaX5xZMaVOHOC1ZQi6eaRAaYParskEF2ZHpy2j6+94AVYVy+m/SJsQFMk8MzGjIC/99fOQkPAm7EElNmifOX9EbU4xB0hwNx/LSPTOOQXInJ2rvYZVxqN6/DdLoPPcE9vZgho8WFBgIMQL8sgWnRjuvNcfpCMALCEZk49YQ+KleHgb/N7yZ1+6dex22w8GT3vXyK9GnfecWIjj0Ad2bu23VrTI4D9djVxDFqI7jrIbHbIZsboY3iMuf7qQei1f+uxTDFeW+Ze8FZnmaNiWoD1qi/NBtVHzDK+zcByasVvbhAreddIZNHnARkYW54lbTHdolklFUE3ik8Gyc1FR20mSsVLp15uJaP3l/HKYwEeMhimaloe7p55oihKfrOGvkKpjf2Sn+nElRBRuETqmztuurKnQfroFNapWG8Jq0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 10:53:08 +0900 Sergey Senozhatsky <senozhatsky@chromium.org> wrote:

> On (26/11/27 10:53), SJ Park wrote:
> > On Fri, 27 Nov 2026 12:16:38 +0900 Sergey Senozhatsky <senozhatsky@chromium.org> wrote:
> > 
> > > Route zram patches via linux-mm and linux-block lists,
> > > rather than through the generic linux-kernel.
> > > 
> > > While at it, fix a DRVIER typo.
> > > 
> > > Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> 
> [.]
> 
> > >  
> > > -ZRAM COMPRESSED RAM BLOCK DEVICE DRVIER
> > > +ZRAM COMPRESSED RAM BLOCK DEVICE DRIVER
> > 
> > Thinking loud.  I was wondering what is changed here.  I found it is fixing the
> > typo: s/drvier/driver/.
> 
> It is mentioned in the commit message, the last sentence :)

You're right.  Thank you for correcting :)


Thanks,
SJ

[...]

