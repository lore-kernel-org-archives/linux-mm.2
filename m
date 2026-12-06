Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F31D4606A324
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 19:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUu7gy6P
Received: by kanga.kvack.org (Postfix)
	id 97BFC6B05C8; Sun,  6 Dec 2026 14:00:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92CAB6B05C9; Sun,  6 Dec 2026 14:00:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8693E6B05CA; Sun,  6 Dec 2026 14:00:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6235B6B05C8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:00:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EF76F4087F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:00:39 +0000 (UTC)
X-FDA: 85514474598.24.96BC0FC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 398AE1C0012
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 19:00:38 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SUu7gy6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796583638;
	b=LeQiFgj1Ee5qAoCxsbRFRscPovFOznlOim5cyvdh3Nitl9j3ZiKVTQeuneyPIadiOy2q7A
	k3IHSF+/Y6MB08WKjH6wBYhNCBmXW4H0OJKZQm/ijfRnRV8AwVqE9ScQZeSS2E+zjCrXK0
	hulsWQzjwI/Mis4KPbZzrFjnIdpRqKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796583638;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=29LYX0kZpzd06QBCMVfXyAoKmY1ycq1mvfpKykdBEDk=;
	b=0yAXqpvU3gr0SVo/4isPQhGwTiLzIoxbkv0oKivRl3d6z4OFQ4VL1WZfCWQZTrUKhWAt6v
	y3t2w5MLGPFxQN6EGV7/CruVnF/0ghFpy7Qj2Vz3VYnCC+/0ndLqr0YldYKv5S0yQ+uwns
	v13BkY8Piw3n6bghFiMfZQhzxgjSQAY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SUu7gy6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3125F41845;
	Sun,  6 Dec 2026 19:00:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5FF1F0092B;
	Sun,  6 Dec 2026 19:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583637;
	bh=29LYX0kZpzd06QBCMVfXyAoKmY1ycq1mvfpKykdBEDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SUu7gy6PFidmoy7fpXQ92RXaJJDB6HLqjyfg3F7UTDUP4lCmIu2QoEdgJVwM2knNK
	 K82BR2PcQF3Qd4XC/NFBZX9Guvld6+Ht1h3LPp+yaOMjwfCVFHw9qtnhHYS+5OYJHn
	 RSAEaXRPaY8t2TaxDpU0LyQ/KneJHA7unolloF6UBJC+E18/09pG/ukNqvb36V6Wxw
	 8UGs6fKim9PUGeBA8EGi+d80+KIakMld0FiAfR4VQU0zDH/acUAi7xl+JsVYDgvKW7
	 or9UPCBBOaN0VavqtToBgd8gatLZLpEaIGLbkrdtwP10HMfZm19TlsJcnPEh0s6JHY
	 PHOcjk85kxhYQ==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 11:00:24 -0800
Message-ID: <20261206190025.87138-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206095226.310682-3-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 398AE1C0012
X-Stat-Signature: oh1m1q6idi3wu9uq75rb8zjwu5ci487w
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796583638-662181
X-HE-Meta: U2FsdGVkX19yr4YIZux/gtr4eCinit6qFOx8lKGuMuY2x+iUsaqtDn8Wiq/HW0mHMKZZxXlGwzCJzjgvuGX1z2Awo04unlXvftbjVGHSYarzMbLIny6+Sb9YPXFEcOb4k+GpOaWYHUgVMVZ1gpfptjvWT2PjcRftOcv06B6F/+3rTRZZ/LrNxvqtfRTKekJG4REIp79H9gW3WnaEpwJ5YZmpSwtxkBQ2Gh+eE1nDXtiEigHUoGzSE/qY//2npPmqrQy/dVCzmJTgQ7T/XyQMX0nVirRjyBuvAlGx3b7lIIWTaKfdeuuD2zO9wiHb7p3kq06KMvi9WZpjHkeZpgM28PAq/971apDUFjsX25nRE8gtRM0bBJgUuxtpo0lALiD4Iyo40RIlzYA/WfRDNO7p/aMXGev54J7kGTbuEqPWMnfoSM/FnV4rc7lOxBsJnDOhBy8bmcmvU3ucPaDcHFY49S5EthUMgKnW94y/HTmR3MsXS3JNP34oWLrA+vX/JAwbcDAIxFVlrbTnF5DVYDAaQ+Qv/sfe+swOnvtvDIrm1Ox345TpKQjB43eukSOhrZ/BEMJ1NUT6xAsJqIPfNxuVDBzUP7p3eHRD2HG/HjvHH8ltaCR3vzL4URLDvTPa+GvZ7FfiYRo+ParVQv8yIilyjHG6wrdi7ivmDR2sj0k+KBVaB1VVGEHG3TBFsQe8wK2M7fHTI9WYyX38EbDSZ4/Azb6hXzaRddF8DE7zwWrdqZHOPgEdGs8RooVRPBcf+OBJSt4aBAxgaKU4Qgahex6FFn9G8l/8wmKRZA5prpRWFIpxOkCP5yaDq3LR+KMRMQnTypc2u2bncZpPY2SPlx5odLg4khvp7FEb4cA3brMytHLMQ3XMr6xu2rXajwIsLH/BK0XBzc+WIrJCNv5mdh9mv1e7Qym8iYT6wjeer+0mGBpMFA6QTnQk7IRznp8pS7uRJYIoKzF692vFVJFis/E
 6x3JT27F
 520Vvv138d3OubI6zYDgVAXYiGAVP/GvTDwn3GlUgaAGqOTaB3A4IrbfFGfci3/Cv/PSVr7mBKZ/7In+1JmeQOftLlJbV5b5WZSvZHSqRHKsCj0Vq550X3DS1shscd6DOJeqSt7JcSDwYarkzukCojkR92R/mR4H3mUlqyceltMEXtwWAbYtz1DoQNHEBEyoKAY8GqEeaMZ1ElUhqAM9qukO8Rj15r95qGuLigDK9Rt73Rnrhx6u+KFEZg4LewBUk/Ow2GHImHwEaT1XDqpduRqIOxj2HhazycBoG5HhP8ydXK19yuiLvzecoTZR1dVQ6emRUV3jhrJ30HUgenQmj3fZCuu53Yg/g5IdwmQigztUcbPVzDFJho9+wGRixZbounxDcb0uSdGTx9+TKd3MUzD75zdq4Z+itgMXLH0uLZeeXviIAx2PhUDv75vBfUOweHpeFRXbTM4XCUO6U79A/rqQWXifMa3V3miLo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sun,  6 Dec 2026 17:52:26 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Check for that and fail with the child's return code instead.

It doesn't mean DAMON's functionality is broken.  Let's skip instead.

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..127253f29c9f 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,12 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> +    if schemes[0].stats is None:
> +        print('access_memory terminated early: %d' % proc.returncode)

It's unclear if it is due to access_memory is terminated.  Let's just say stats
are not collected.

Also, what if the second scheme's stat was collected?  Shouldn't we test both
schemes's stats fields?

> +        err = kdamonds.kdamonds[0].stop()

You can use kdamonds.stop().  Also, because this is 'vaddr' mode, DAMON will
automatically be stopped after access_memory is terminated.  So this is not
really needed in my opinion.

> +        if err is not None:
> +            print('kdamond stop failed: %s' % err)
> +        exit(1)

I think it makes sense to skip instead of fail.


Thanks,
SJ

[...]

