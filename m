Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6022E606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu0xu+YS
Received: by kanga.kvack.org (Postfix)
	id 7F7386B070F; Fri, 11 Dec 2026 08:37:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A6CB6B0711; Fri, 11 Dec 2026 08:37:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 695686B0712; Fri, 11 Dec 2026 08:37:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0B7346B070F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:37:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 921F7120A2B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:37:21 +0000 (UTC)
X-FDA: 85531803882.14.EF82B86
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id EBDCE140012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:37:19 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bu0xu+YS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996240;
	b=IbN7s4ht3TvshzJUHHVYDX2S3z3KwZYiD9JBRcUFXa0arJ5Coo2qEGBIqqmbtcj0rAT0Ph
	W6Rf0ZUWrw9eifL5jiy3a51ZhVWMCseW1LMe0ZXXtAZNw9Z1FHWi74cknEbyqEctgKj5U8
	xcCYIDXSnSnjiWT4UEhf1gUVTpsyvYo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wsmSv3WAC/09neq3nXlHgxGF8MRyfv9VLrF154pdbbY=;
	b=KXb9dPHfUhbLbAG4xlnErm6jHXOpjYT0Th5e/gACrlPvg9yt10XSNhZcvjJzfItuc7KYT2
	WETDtMAeylnM/dqRIgvs6aPhvLYZSoZ+6T5aSjh+iNiNHPYQkFvFW9shwxntUtK405/dwE
	S0OUHHfeWLCMhrInTnD5sYr2iFbiw3Q=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bu0xu+YS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31ACD404E3;
	Fri, 11 Dec 2026 13:37:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64681F0092B;
	Fri, 11 Dec 2026 13:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996239;
	bh=wsmSv3WAC/09neq3nXlHgxGF8MRyfv9VLrF154pdbbY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bu0xu+YS5EOqqn1bislvVnvYBFVZQY7HpJDTQORdOHdadtm7O71yGvvlSvZiWz+rM
	 v4oSuTRy1UX+awAjnD9WuYOVIyePFZT8Sc6/eHnqPND66FJWWXTYVYJaw8I7Lx4b9T
	 9O6+sQMyi+PcZh3taZuL48S3ysa4/kMw3LR51AHbxbj9iZ2+OrurnPK6m/qHSaFLN2
	 QWYYankVOFBSa+SIwVtA8aFDQa7KA/kVx8ZEQ6beUB4G0Lvi6biiH6Z65AlvNKuN0B
	 fMzxYMZIJt13tuGJjvDwTV6IG3niNmnlH4mbJGoL6KdKxM275kPU2pSb4sPRV9p3pl
	 LuRkN7MvTcNXw==
Date: Fri, 11 Dec 2026 14:37:03 +0100
From: Christian Brauner <brauner@kernel.org>
To: Ye Liu <ye.liu@linux.dev>, Tony Luck <tony.luck@intel.com>, 
	Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Al Viro <viro@zeniv.linux.org.uk>, 
	Andrew Morton <akpm@linux-foundation.org>, Alexey Dobriyan <adobriyan@gmail.com>, Ye Liu <liuye@kylinos.cn>, 
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>, Oleg Nesterov <oleg@redhat.com>
Cc: Michal Hocko <mhocko@suse.com>, SJ Park <sj@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Lorenzo Stoakes <ljs@kernel.org>, peterz@infradead.org, 
	paulmck@kernel.org, mingo@redhat.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	mic@digikod.net, tglx@kernel.org, david@kernel.org, linmiaohe@huawei.com, 
	nao.horiguchi@gmail.com, rafael@kernel.org, gnoack3000@gmail.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, rcu@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, rientjes@google.com, shakeel.butt@linux.dev, xu.xin16@zte.com.cn, 
	chengming.zhou@linux.dev, will@kernel.org, boqun@kernel.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, josh@joshtriplett.org, urezki@gmail.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, pavel@kernel.org, lance.yang@linux.dev, 
	mhiramat@kernel.org, pmladek@suse.com, longman@redhat.com, 
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com, qiang.zhang@linux.dev, 
	dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, mark.rutland@arm.com, Dave.Martin@arm.com, james.morse@arm.com, 
	babu.moger@amd.com
Subject: Re: [PATCH v4 13/15] fs: convert process/thread iterators to
 for_each_*_rculock
Message-ID: <20261211-erfunden-konflikt-hartgesotten-ef2aa0e00025@brauner>
References: <20260921092101.89285-1-ye.liu@linux.dev>
 <20260921092101.89285-14-ye.liu@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20260921092101.89285-14-ye.liu@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EBDCE140012
X-Stat-Signature: nw17dng1ci5zmngz56gyqnnd4pbihdka
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796996239-480919
X-HE-Meta: U2FsdGVkX1+u2DvoT+OO4OZMAhJyhHXtgWDvrpt0MaPihH7D8/vqe7vDFr4Q6vbK8/OY5EQgE95oBAExm+Zp+HY+PnCSBF/0VdynGYiQuiS3i8Uuy5i9erNw70EEOlnHjmWb3dSjz+3C2mKR4DKAX2hH6O+vrFUjLwi7qKcUjl20NbgtNgWhsQIQW0b77zrngStI72iEhP5O+xcnGEq9k/Z9TGjhSrb7+I5q7k5sH6YrWdgwaZ9peiv/Hb8LhpAnl596VTkaOUJSMYQpiIT0gW4ioIaGsx8rLxtFu2fvUwjWLHs8MSw0jsSJHA4+hgRlZ7H6EJVzq/jJecQbqwGqSNio3HhCs/+afxyX93w49PREPOcXk/cft6qz2VT5i1uu3BsamEl55BeXlF6P6ToosymN8D4n9YeQPl0cidVrmfgzf8jSO6qEdbyzFdNQO+tlNovcOxqlRTD+lz03GTUN7wHfLe/h0cw8AA1FP/CP+RMBYZ2SCsmsreEDvJQLxqgiSrNuqBl2nE5fq2s6diqlj4k4jXjTgu/ajjoWcPA8f0HWdayoI17+W18Wrt5eZWQzu/YvnlM4QE/oLfGZAYLTWxoKnn7U3a2APHkzyNq7MAiDTPyNxuE3GpMsyIchWRzuIT6IOc1vCd+uw13XqkO/NiG/15pOlBTSF4EWqQXQOUyFQv2bcY+GJU2b48Ioi7gp2GkOt+MrTRieBO7A+mlfo1MO/x4mO1Fryh1pwFJGi3ThUAq40U2qQOahuMg1H6XZFegla2cmUTZFMSdGmTWzXLj/lU3qzkygCCXbAYcPzK6tdLM8jwC0wC5PWV68NRMn5k4CtwCp4Rm/FurB/LmpkuSw0w5pk19UwX38uejP6OpW4xo5hgmfx8q4KLFItQ0HhXwxjg3ZIJljJCSs4Euh/dNvJa0t6umW+Fx6Qr6shnJ2SZGBySX8+epLC0BpnOhbFLwj5GLs61R4095WOvN
 fSkTdshW
 z9+n8eyhg05ksmLO6/GE1J+3o36GPKo531KAv1XDNaKYK85hDi0vRORfs0DYEMK2Qh6c2PRsKtWzn1PNhSFJVM81c7OwNIIfUush/OZssvh9r/kYz5l+KLGDypJc3MD4gpG1XwOlwcJHqXYJxAnbjZvUGiLLSPuwVi30NzZf2BqEi7aSuKi87n4uEBjjFkOPQtupzS/PatWeauGl7ee47oftLOkwNVxVfcZI4sQ+7sAJR2A6Z+W8uqo87sFvxu0xvKQH8XnXjzIDJPMRIzPxpXt2KZBftahXobz44SX9Ve++wKb279N6w6XkS3JU7SkpaZUVCaoMcDya/iwvMXMWxd43FWvWEs6pgd86gvgMqkBUWNdoNHJaDABDcPex1TTtuNy+CJs9q5CLpVFHUjV0p7p0aLlH7uuzFrBUfnrkDQ1/IHaOG7JJ8TmdyDPrt2cJg25lAakypsdJk0Huf8KYraHvbNa+c2ogpVFVlA41E6nn39B9icJM4ZFhO8PkzgVP2/fT5SNMqhoLhaLeifNOQv7n/2PKhonWwEKB1fv2C4H4s3rZjev7fy/oxOuWoImLb77B3VvBo56Q7Ky/4L6NUkkzXfGUZ+hVpvxFQuLiQr/bdeWclwWUBiF4l85UdJ8mBDNOwmEjvkscn+85R5kfudUvArGOWushv5gIlx34RJW0P1poo/R2PafjxqRCxqTeNWWNy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Sep 21, 2026 at 05:20:59PM +0800, Ye Liu wrote:
>  fs/proc/base.c        | 4 +---

For the procfs part:
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>

-- 

